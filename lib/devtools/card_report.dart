import 'dart:convert';
import 'dart:typed_data';

import '../models/asn1/rsp_definitions.g.dart';
import '../utils/hex_utils.dart';
import '../utils/mcc_mapper.dart';
import 'dev_tools_target.dart';
import 'es10_registry.dart';

/// One read-only ES10 question.
class CardQuery {
  const CardQuery(this.title, this.request, this.summarize);

  final String title;

  /// The ES10 request in hex.
  final String request;

  /// The answer in a few lines.
  final List<String> Function(Uint8List response) summarize;
}

class CardAnswer {
  const CardAnswer(this.query, this.elapsed, {this.response, this.error});

  final CardQuery query;
  final Duration elapsed;
  final Uint8List? response;
  final Object? error;

  List<String> get summary {
    if (error != null) return ['$error'];
    try {
      return query.summarize(response!);
    } catch (e) {
      return ['Could not be read: $e'];
    }
  }
}

class CardReport {
  const CardReport({
    required this.readerName,
    required this.adapterType,
    required this.aid,
    required this.channel,
    required this.atr,
    required this.answers,
    required this.roundTrips,
  });

  final String readerName;
  final String adapterType;
  final String? aid;
  final int channel;
  final String? atr;
  final List<CardAnswer> answers;

  /// Times of the same short request repeated, fastest first.
  final List<Duration> roundTrips;

  String toText({required bool shareable}) {
    final out = StringBuffer()
      ..writeln(
        shareable
            ? 'Card report, identifying values removed'
            : 'Card report, COMPLETE: contains identifiers',
      )
      // A Bluetooth reader's name can hold its serial number.
      ..writeln(
        'Reader: ${shareable ? adapterType : '$readerName ($adapterType)'}',
      )
      ..writeln('AID: ${aid ?? '-'} on channel $channel')
      ..writeln('ATR: ${atr ?? '-'}');
    if (roundTrips.isNotEmpty) {
      out.writeln('Round trip: ${describeRoundTrips()}');
    }
    for (final answer in answers) {
      final function =
          es10Functions[trySingleTlv(
            HexUtils.hexToBytes(answer.query.request),
          )?.tag];
      final showValues = !shareable || (function?.shareable ?? false);
      out
        ..writeln()
        ..writeln(
          '${answer.query.title} (${answer.elapsed.inMilliseconds} ms)',
        );
      if (answer.error != null) {
        out.writeln('  ${answer.error}');
        continue;
      }
      if (showValues) {
        for (final line in answer.summary) {
          out.writeln('  $line');
        }
      }
      out.write(outlineTlv(answer.response!, values: showValues, indent: '  '));
    }
    return out.toString();
  }

  String describeRoundTrips() {
    String ms(Duration d) => (d.inMicroseconds / 1000).toStringAsFixed(1);
    return '${ms(roundTrips[roundTrips.length ~/ 2])} ms median, '
        '${ms(roundTrips.first)}-${ms(roundTrips.last)} ms '
        'over ${roundTrips.length}';
  }
}

final List<CardQuery> cardQueries = [
  CardQuery('EID', 'BF3E035C015A', (data) {
    final eid = GetEuiccDataResponse.decode(data).eidValue;
    return [eid == null ? 'Not returned' : HexUtils.bytesToHex(eid)];
  }),
  CardQuery('EuiccInfo1', 'BF2000', (data) {
    final info = EUICCInfo1.decode(data);
    return [
      'Lowest SGP.22 version ${_version(info.lowestSvn)}',
      '${info.euiccCiPKIdListForVerification?.length ?? 0} CI keys to verify, '
          '${info.euiccCiPKIdListForSigning?.length ?? 0} to sign',
    ];
  }),
  CardQuery('EuiccInfo2', 'BF2200', (data) {
    final info = EUICCInfo2.decode(data);
    return [
      'Firmware ${_version(info.euiccFirmwareVersion)}, '
          'lowest SGP.22 version ${_version(info.lowestSvn)}',
      'Forbidden policy rules: ${_rules(info.forbiddenProfilePolicyRules)}',
    ];
  }),
  CardQuery('Configured addresses', 'BF3C00', (data) {
    final resp = EuiccConfiguredDataResponse.decode(data);
    final address = resp.defaultDpAddress;
    return [
      'Default SM-DP+: ${address == null || address.isEmpty ? 'none' : address}',
      'Root SM-DS: ${resp.rootDsAddress ?? 'none'}',
    ];
  }),
  CardQuery('Rules authorisation table', 'BF4300', (data) {
    final rules = GetRatResponse.decode(data).rat ?? const [];
    if (rules.isEmpty) return ['Empty: no operator may set policy rules'];
    return [for (final rule in rules) describeRat(rule)];
  }),
  CardQuery(
    'Profiles',
    // ICCID, AID, state, names, class, owner and policy rules; no icons.
    'BF2D0C5C0A5A4F9F709091929599B7',
    (data) {
      final resp = ProfileInfoListResponse.decode(data);
      if (resp.profileInfoListError != null) {
        return ['Refused: ${resp.profileInfoListError!.name}'];
      }
      final profiles = resp.profileInfoListOk ?? const [];
      if (profiles.isEmpty) return ['None'];
      return [
        for (final p in profiles)
          '${_text(p.serviceProviderName) ?? _text(p.profileName) ?? 'Unnamed'}'
              ': ${p.profileState?.name ?? 'unknown state'}'
              '${(p.profilePolicyRules?.value ?? 0) == 0 ? '' : ', ${_rules(p.profilePolicyRules)}'}',
      ];
    },
  ),
  CardQuery('Pending notifications', 'BF2800', (data) {
    final list = ListNotificationResponse.decode(data).notificationMetadataList;
    if (list == null || list.isEmpty) return ['None'];
    return ['${list.length} waiting to be sent'];
  }),
];

Future<CardReport> readCardReport(
  DevToolsTarget target, {
  int roundTripSamples = 10,
  void Function(CardAnswer answer)? onAnswer,
}) {
  return target.withCard(() async {
    final channel = await target.manager.openSession();
    try {
      final answers = <CardAnswer>[];
      for (final query in cardQueries) {
        final watch = Stopwatch()..start();
        CardAnswer answer;
        try {
          final response = await target.manager.transmitLogicalApdu(
            channel,
            HexUtils.hexToBytes(query.request),
          );
          answer = CardAnswer(query, watch.elapsed, response: response);
        } catch (e) {
          // Cards may leave functions out; the others still answer.
          answer = CardAnswer(query, watch.elapsed, error: e);
        }
        answers.add(answer);
        onAnswer?.call(answer);
      }

      final roundTrips = <Duration>[];
      try {
        for (var i = 0; i < roundTripSamples; i++) {
          final watch = Stopwatch()..start();
          await target.manager.transmitLogicalApdu(
            channel,
            HexUtils.hexToBytes('BF2000'),
          );
          roundTrips.add(watch.elapsed);
        }
      } catch (_) {
        roundTrips.clear();
      }
      roundTrips.sort();

      return CardReport(
        readerName: target.reader.name,
        adapterType: target.reader.source.runtimeType.toString(),
        aid: channel.aid,
        channel: channel.channelNumber,
        atr: target.adapter.lastAtr,
        answers: answers,
        roundTrips: roundTrips,
      );
    } finally {
      await channel.close();
    }
  });
}

/// One RAT rule in words.
String describeRat(ProfilePolicyAuthorisationRule rule) {
  final operators = rule.allowedOperators ?? const <OperatorId>[];
  final names = operators.map((operator) {
    final digits = operator.mccMnc == null
        ? ''
        : HexUtils.bytesToHex(operator.mccMnc!).toUpperCase();
    if (digits.isEmpty) return 'unspecified operator';
    if (digits == 'EEEEEE') return 'any operator';
    final parsed = MccMapper.parseOperatorId(operator.mccMnc);
    return parsed == null ? digits : '${parsed['mcc']}-${parsed['mnc']}';
  });
  final consent =
      (rule.pprFlags ?? 0) &
          ProfilePolicyAuthorisationRule_pprFlags.consentRequired !=
      0;
  return '${_rules(rule.pprIds)}: '
      '${names.isEmpty ? 'no operator' : names.join(', ')}, '
      'user consent ${consent ? 'required' : 'not required'}';
}

String _rules(PprIds? rules) {
  final value = rules?.value ?? 0;
  if (value == 0) return 'none';
  return [
    if (value & PprIds.pprUpdateControl != 0) 'PPR update control',
    if (value & PprIds.ppr1 != 0) 'PPR1 (cannot be disabled)',
    if (value & PprIds.ppr2 != 0) 'PPR2 (cannot be deleted)',
    if (value & ~7 != 0) 'other 0x${(value & ~7).toRadixString(16)}',
  ].join(' + ');
}

String _version(Uint8List? version) =>
    version == null || version.isEmpty ? '-' : version.join('.');

/// Generated models keep one character per octet.
String? _text(String? raw) {
  if (raw == null || raw.isEmpty) return null;
  try {
    return utf8.decode(raw.codeUnits);
  } on FormatException {
    return raw;
  }
}

final _address = RegExp(
  r'^(?=.{1,253}(:\d{1,5})?$)([A-Za-z0-9]([A-Za-z0-9-]{0,61}[A-Za-z0-9])?\.)+'
  r'[A-Za-z0-9-]{2,63}(:\d{1,5})?$',
);

/// Whether [address] may be stored as the default SM-DP+. Empty clears it.
bool isValidSmdpAddress(String address) =>
    address.isEmpty || _address.hasMatch(address);
