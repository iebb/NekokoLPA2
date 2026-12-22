import 'dart:convert';
import 'dart:typed_data';

import 'package:asn1_codegen/runtime.dart';

import '../models/asn1/rsp_definitions.g.dart';
import '../utils/hex_utils.dart';

/// What a command does to the card, as far as this app can tell.
enum CardEffect {
  /// Only reads.
  read,

  /// Changes something, or is not known to be harmless.
  change,

  /// Erases profiles.
  erase,
}

typedef Es10Decoder = Object Function(Uint8List data);

class Es10Function {
  const Es10Function(
    this.name,
    this.effect, {
    this.request,
    this.response,
    this.shareable = false,
  });

  final String name;
  final CardEffect effect;
  final Es10Decoder? request;
  final Es10Decoder? response;

  /// Whether the values say nothing about the card's owner, so that an export
  /// meant for sharing may include them.
  final bool shareable;
}

/// SGP.22 messages by their root tag.
final Map<int, Es10Function> es10Functions = {
  0xBF20: const Es10Function(
    'GetEuiccInfo1',
    CardEffect.read,
    request: GetEuiccInfo1Request.decode,
    response: EUICCInfo1.decode,
    shareable: true,
  ),
  0xBF21: const Es10Function(
    'PrepareDownload',
    CardEffect.change,
    request: PrepareDownloadRequest.decode,
    response: PrepareDownloadResponse.decode,
  ),
  0xBF22: const Es10Function(
    'GetEuiccInfo2',
    CardEffect.read,
    request: GetEuiccInfo2Request.decode,
    response: EUICCInfo2.decode,
    shareable: true,
  ),
  0xBF23: const Es10Function(
    'InitialiseSecureChannel',
    CardEffect.change,
    request: InitialiseSecureChannelRequest.decode,
  ),
  0xBF25: const Es10Function(
    'StoreMetadata',
    CardEffect.change,
    request: StoreMetadataRequest.decode,
  ),
  0xBF28: const Es10Function(
    'ListNotification',
    CardEffect.read,
    request: ListNotificationRequest.decode,
    response: ListNotificationResponse.decode,
  ),
  0xBF29: const Es10Function(
    'SetNickname',
    CardEffect.change,
    request: SetNicknameRequest.decode,
    response: SetNicknameResponse.decode,
  ),
  0xBF2B: const Es10Function(
    'RetrieveNotificationsList',
    CardEffect.read,
    request: RetrieveNotificationsListRequest.decode,
    response: RetrieveNotificationsListResponse.decode,
  ),
  0xBF2D: const Es10Function(
    'GetProfilesInfo',
    CardEffect.read,
    request: ProfileInfoListRequest.decode,
    response: ProfileInfoListResponse.decode,
  ),
  0xBF2E: const Es10Function(
    'GetEuiccChallenge',
    CardEffect.read,
    request: GetEuiccChallengeRequest.decode,
    response: GetEuiccChallengeResponse.decode,
  ),
  0xBF30: const Es10Function(
    'RemoveNotificationFromList',
    CardEffect.change,
    request: NotificationSentRequest.decode,
    response: NotificationSentResponse.decode,
  ),
  0xBF31: const Es10Function(
    'EnableProfile',
    CardEffect.change,
    request: EnableProfileRequest.decode,
    response: EnableProfileResponse.decode,
  ),
  0xBF32: const Es10Function(
    'DisableProfile',
    CardEffect.change,
    request: DisableProfileRequest.decode,
    response: DisableProfileResponse.decode,
  ),
  0xBF33: const Es10Function(
    'DeleteProfile',
    CardEffect.erase,
    request: DeleteProfileRequest.decode,
    response: DeleteProfileResponse.decode,
  ),
  0xBF34: const Es10Function(
    'eUICCMemoryReset',
    CardEffect.erase,
    request: EuiccMemoryResetRequest.decode,
    response: EuiccMemoryResetResponse.decode,
  ),
  0xBF36: const Es10Function(
    'BoundProfilePackage',
    CardEffect.change,
    request: BoundProfilePackage.decode,
  ),
  0xBF37: const Es10Function(
    'ProfileInstallationResult',
    CardEffect.change,
    response: ProfileInstallationResult.decode,
  ),
  0xBF38: const Es10Function(
    'AuthenticateServer',
    CardEffect.change,
    request: AuthenticateServerRequest.decode,
    response: AuthenticateServerResponse.decode,
  ),
  0xBF3C: const Es10Function(
    'GetEuiccConfiguredData',
    CardEffect.read,
    request: EuiccConfiguredDataRequest.decode,
    response: EuiccConfiguredDataResponse.decode,
  ),
  0xBF3E: const Es10Function(
    'GetEID',
    CardEffect.read,
    request: GetEuiccDataRequest.decode,
    response: GetEuiccDataResponse.decode,
  ),
  0xBF3F: const Es10Function(
    'SetDefaultDpAddress',
    CardEffect.change,
    request: SetDefaultDpAddressRequest.decode,
    response: SetDefaultDpAddressResponse.decode,
  ),
  0xBF41: const Es10Function(
    'CancelSession',
    CardEffect.change,
    request: CancelSessionRequest.decode,
    response: CancelSessionResponse.decode,
  ),
  0xBF43: const Es10Function(
    'GetRAT',
    CardEffect.read,
    request: GetRatRequest.decode,
    response: GetRatResponse.decode,
    shareable: true,
  ),
  0xBF44: const Es10Function(
    'LoadRpmPackage',
    CardEffect.change,
    request: LoadRpmPackageRequest.decode,
    response: LoadRpmPackageResult.decode,
  ),
};

/// Parts of a bound profile package, which are loaded one element at a time.
const Map<int, String> _bppSegments = {
  0xA0: 'BPP firstSequenceOf87',
  0xA1: 'BPP sequenceOf88',
  0xA2: 'BPP secondSequenceOf87',
  0xA3: 'BPP sequenceOf86',
  0x86: 'BPP profile element',
  0x87: 'BPP configuration',
  0x88: 'BPP metadata',
};

String es10Name(int tag) =>
    es10Functions[tag]?.name ?? _bppSegments[tag] ?? 'Tag ${hexTag(tag)}';

String hexTag(int tag) {
  final hex = tag.toRadixString(16).toUpperCase();
  return hex.length.isOdd ? '0$hex' : hex;
}

/// Reads every element of [data], or returns null when it is not a run of
/// complete BER elements.
List<Asn1Node>? tryParseTlv(Uint8List data) {
  if (data.isEmpty) return null;
  try {
    final reader = Asn1Reader(data);
    final nodes = <Asn1Node>[];
    while (reader.hasMore) {
      final node = reader.readNext();
      if (node == null) return null;
      nodes.add(node);
    }
    return nodes;
  } on FormatException {
    return null;
  }
}

/// The single element [data] consists of, or null.
Asn1Node? trySingleTlv(Uint8List data) {
  final nodes = tryParseTlv(data);
  return nodes?.length == 1 ? nodes!.single : null;
}

/// The typed SGP.22 reading of [data], or null when it is not one this app
/// models.
String? decodeEs10(Uint8List data, {required bool isResponse}) {
  final node = trySingleTlv(data);
  if (node == null) return null;
  final function = es10Functions[node.tag];
  final decoder = isResponse ? function?.response : function?.request;
  if (decoder == null) return null;
  try {
    return decoder(data).toString();
  } catch (_) {
    return null;
  }
}

/// The elements inside [node], or null when it holds a plain value.
List<Asn1Node>? tlvChildren(Asn1Node node) {
  var first = node.tag;
  while (first > 0xFF) {
    first >>= 8;
  }
  if (first & 0x20 == 0) return null;
  if (node.value.isEmpty) return const [];
  return tryParseTlv(node.value);
}

/// A reading of a primitive value, beside its hex, or null.
String? describeTlvValue(Asn1Node node) {
  final value = node.value;
  if (value.isEmpty) return null;
  if (node.tag == 0x5A) {
    final hex = HexUtils.bytesToHex(value);
    if (value.length == 16) return 'EID $hex';
    final iccid = HexUtils.swapNibbles(hex).toUpperCase().replaceAll('F', '');
    return 'ICCID $iccid';
  }
  if (node.tag == 0x06) return _decodeOid(value);
  if (value.length > 1) {
    final text = _printable(value);
    if (text != null) return '"$text"';
  }
  // Longer short values are mostly versions and flags, not numbers.
  if (value.length <= 2 || (node.tag == 0x02 && value.length <= 4)) {
    return value.fold<int>(0, (sum, byte) => (sum << 8) | byte).toString();
  }
  return null;
}

String? _printable(Uint8List value) {
  final String text;
  try {
    text = utf8.decode(value);
  } on FormatException {
    return null;
  }
  return text.runes.every((r) => r >= 0x20 && r != 0x7F) ? text : null;
}

String? _decodeOid(Uint8List value) {
  final arcs = <int>[];
  var arc = 0;
  for (final byte in value) {
    arc = (arc << 7) | (byte & 0x7F);
    if (byte & 0x80 == 0) {
      arcs.add(arc);
      arc = 0;
    }
  }
  if (arcs.isEmpty || value.last & 0x80 != 0) return null;
  final first = arcs.first < 80 ? arcs.first ~/ 40 : 2;
  return [first, arcs.first - first * 40, ...arcs.skip(1)].join('.');
}

/// An indented outline of [data].
///
/// Without [values] only tags and lengths appear, which is what a shared trace
/// shows for messages that can identify the card or its owner.
String outlineTlv(Uint8List data, {required bool values, String indent = ''}) {
  final nodes = tryParseTlv(data);
  if (nodes == null) {
    return values
        ? '$indent${HexUtils.bytesToHex(data).toUpperCase()}\n'
        : '$indent${data.length} bytes\n';
  }
  final out = StringBuffer();
  void write(Asn1Node node, String prefix) {
    final children = tlvChildren(node);
    out.write('$prefix${hexTag(node.tag)} [${node.value.length}]');
    if (children != null) {
      out.writeln();
      for (final child in children) {
        write(child, '$prefix  ');
      }
      return;
    }
    if (values && node.value.isNotEmpty) {
      out.write(' ${HexUtils.bytesToHex(node.value).toUpperCase()}');
      final description = describeTlvValue(node);
      if (description != null) out.write('  $description');
    }
    out.writeln();
  }

  for (final node in nodes) {
    write(node, indent);
  }
  return out.toString();
}

/// What an ISO 7816 / ETSI status word means.
String describeStatusWord(int sw) {
  final sw1 = sw >> 8;
  final sw2 = sw & 0xFF;
  switch (sw) {
    case 0x9000:
      return 'OK';
    case 0x6283:
      return 'Selected file is deactivated';
    case 0x6700:
      return 'Wrong length';
    case 0x6881:
      return 'Logical channel not supported or closed';
    case 0x6982:
      return 'Security status not satisfied';
    case 0x6983:
      return 'Authentication method blocked';
    case 0x6985:
      return 'Conditions of use not satisfied';
    case 0x6999:
      return 'Applet refused selection';
    case 0x6A80:
      return 'Incorrect data';
    case 0x6A81:
      return 'Function not supported';
    case 0x6A82:
      return 'File or application not found';
    case 0x6A84:
      return 'Not enough memory';
    case 0x6A86:
      return 'Incorrect P1 P2';
    case 0x6A88:
      return 'Referenced data not found';
    case 0x6B00:
      return 'Wrong P1 P2';
    case 0x6D00:
      return 'Instruction not supported';
    case 0x6E00:
      return 'Class not supported';
    case 0x6F00:
      return 'Unspecified card error';
  }
  if (sw1 == 0x61) return 'More data: ${sw2 == 0 ? 256 : sw2} bytes';
  if (sw1 == 0x6C) return 'Wrong Le, use $sw2';
  if (sw1 == 0x91) return 'OK, proactive command pending';
  if (sw1 == 0x63 && sw2 & 0xF0 == 0xC0) {
    return 'Verification failed, ${sw2 & 0x0F} tries left';
  }
  return 'Unknown status';
}

String hexStatusWord(int sw) =>
    sw.toRadixString(16).toUpperCase().padLeft(4, '0');
