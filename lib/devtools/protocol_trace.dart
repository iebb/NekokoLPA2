import 'dart:collection';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';

import '../settings/app_settings.dart';
import '../utils/hex_utils.dart';
import 'apdu_command.dart';
import 'es10_registry.dart';

sealed class TraceEntry {
  TraceEntry(this.time, this.elapsed, this.error);

  final DateTime time;
  final Duration elapsed;
  final Object? error;

  int get size;
}

/// One command and response as they crossed the reader.
class ApduExchange extends TraceEntry {
  ApduExchange({
    required this.source,
    required this.command,
    required DateTime time,
    required Duration elapsed,
    this.response,
    Object? error,
  }) : super(time, elapsed, error);

  final String source;
  final Uint8List command;
  final Uint8List? response;

  int get ins => command[1];

  int get channel =>
      command[0] & 0x40 != 0 ? 4 + (command[0] & 0x0F) : command[0] & 0x03;

  int? get sw {
    final r = response;
    if (r == null || r.length < 2) return null;
    return r[r.length - 2] << 8 | r[r.length - 1];
  }

  Uint8List get responseData {
    final r = response;
    if (r == null || r.length < 2) return Uint8List(0);
    return Uint8List.sublistView(r, 0, r.length - 2);
  }

  @override
  int get size => command.length + (response?.length ?? 0);
}

/// One ES9+ or ES11 request to an SM-DP+ or SM-DS.
class HttpExchange extends TraceEntry {
  HttpExchange({
    required this.url,
    required this.requestBody,
    required DateTime time,
    required Duration elapsed,
    this.status,
    this.responseBody,
    Object? error,
  }) : super(time, elapsed, error);

  final Uri url;
  final String requestBody;
  final int? status;
  final String? responseBody;

  String get function =>
      url.pathSegments.isEmpty ? url.host : url.pathSegments.last;

  @override
  int get size => requestBody.length + (responseBody?.length ?? 0);
}

/// Keeps the most recent card and server exchanges in memory while Developer
/// Mode is on.
///
/// Nothing is written to disk: the entries hold identifiers and, during a
/// download, session material. Commands of a Wi-Fi calling session do not pass
/// through here, so the SIM's authentication results are not recorded.
class ProtocolTrace extends ChangeNotifier {
  ProtocolTrace({
    this.maxEntries = 3000,
    this.maxBytes = 4 * 1024 * 1024,
    bool Function()? isEnabled,
  }) : _isEnabled = isEnabled ?? (() => AppSettings().developerModeEnabled);

  static final ProtocolTrace instance = ProtocolTrace();

  final int maxEntries;
  final int maxBytes;
  final bool Function() _isEnabled;
  final ListQueue<TraceEntry> _entries = ListQueue();
  int _bytes = 0;
  bool _paused = false;

  List<TraceEntry> get entries => List.unmodifiable(_entries);

  bool get paused => _paused;
  set paused(bool value) {
    if (_paused == value) return;
    _paused = value;
    notifyListeners();
  }

  bool get isRecording => !_paused && _isEnabled();

  void clear() {
    _entries.clear();
    _bytes = 0;
    notifyListeners();
  }

  void add(TraceEntry entry) {
    _entries.add(entry);
    _bytes += entry.size;
    while (_entries.length > maxEntries ||
        (_bytes > maxBytes && _entries.length > 1)) {
      _bytes -= _entries.removeFirst().size;
    }
    notifyListeners();
  }

  /// Runs [send] and records what it returned or threw.
  Future<Uint8List> captureApdu(
    String source,
    Uint8List command,
    Future<Uint8List> Function() send,
  ) async {
    if (!isRecording || command.length < 4) return send();
    final time = DateTime.now();
    final watch = Stopwatch()..start();
    Uint8List? response;
    Object? error;
    try {
      return response = await send();
    } catch (e) {
      error = e;
      rethrow;
    } finally {
      add(
        ApduExchange(
          source: source,
          command: Uint8List.fromList(command),
          response: response == null ? null : Uint8List.fromList(response),
          error: error,
          time: time,
          elapsed: watch.elapsed,
        ),
      );
    }
  }
}

/// One logical message: a whole command, put back together from its STORE DATA
/// blocks, and the whole response, from its GET RESPONSE parts.
class TraceMessage {
  TraceMessage(TraceEntry first) : entries = [first];

  final List<TraceEntry> entries;

  TraceEntry get first => entries.first;
  HttpExchange? get http =>
      first is HttpExchange ? first as HttpExchange : null;
  Iterable<ApduExchange> get apdus => entries.whereType<ApduExchange>();

  Duration get elapsed =>
      entries.fold(Duration.zero, (sum, entry) => sum + entry.elapsed);

  Object? get error => entries.last.error;

  int? get sw => http == null ? apdus.last.sw : null;

  late final Uint8List requestData = _join(
    apdus
        .where((e) => e == first || !_isFollowUp(e))
        .map((e) => commandData(e.command)),
  );

  late final Uint8List responseData = _join(apdus.map((e) => e.responseData));

  /// GET RESPONSE, or a repeat with the Le the card asked for.
  bool _isFollowUp(ApduExchange exchange) {
    if (exchange.ins == 0xC0) return true;
    final index = entries.indexOf(exchange);
    final before = entries[index - 1] as ApduExchange;
    return (before.sw ?? 0) >> 8 == 0x6C;
  }

  String get name => http != null
      ? http!.function
      : describeApdu(apdus.first.ins, requestData);

  bool get failed {
    if (error != null) return true;
    final h = http;
    if (h != null) {
      return (h.status ?? 0) ~/ 100 != 2 ||
          (h.responseBody?.contains('"Failed"') ?? false);
    }
    final value = sw;
    if (value == null) return true;
    return !const [0x90, 0x91, 0x61, 0x62].contains(value >> 8);
  }
}

Uint8List _join(Iterable<Uint8List> parts) {
  final out = BytesBuilder(copy: false);
  parts.forEach(out.add);
  return out.toBytes();
}

/// The data field of a raw command, in short or extended form.
Uint8List commandData(Uint8List command) {
  if (command.length <= 5) return Uint8List(0);
  final extended = command[4] == 0 && command.length > 7;
  final start = extended ? 7 : 5;
  final length = extended ? command[5] << 8 | command[6] : command[4];
  final end = start + length;
  return Uint8List.sublistView(
    command,
    start,
    end > command.length ? command.length : end,
  );
}

/// Puts [entries] back together into messages, oldest first.
List<TraceMessage> groupTrace(Iterable<TraceEntry> entries) {
  final messages = <TraceMessage>[];
  final open = <(String, int), TraceMessage>{};
  for (final entry in entries) {
    if (entry is! ApduExchange) {
      messages.add(TraceMessage(entry));
      continue;
    }
    final key = (entry.source, entry.channel);
    final current = open[key];
    if (current != null && _continues(current.entries.last, entry)) {
      current.entries.add(entry);
      continue;
    }
    messages.add(open[key] = TraceMessage(entry));
  }
  return messages;
}

bool _continues(TraceEntry last, ApduExchange next) {
  if (last is! ApduExchange) return false;
  final sw = last.sw;
  if (sw == null) return false;
  if (sw >> 8 == 0x61) return next.ins == 0xC0;
  if (sw >> 8 == 0x6C) return next.ins == last.ins;
  if (sw != 0x9000 || next.ins != last.ins) return false;
  if (last.ins == 0xE2) {
    return last.command[2] & 0x80 == 0 &&
        next.command[3] == (last.command[3] + 1) & 0xFF;
  }
  return last.command[0] & 0x10 != 0 && last.command[0] & 0x40 == 0;
}

/// Writes [messages] as text.
///
/// The shareable form keeps names, structure, sizes, status and timing.
/// Values appear only for messages that describe the chip rather than its
/// owner, so EIDs, ICCIDs, activation codes and signatures are left out.
String exportTrace(List<TraceMessage> messages, {required bool shareable}) {
  final out = StringBuffer()
    ..writeln(
      shareable
          ? 'Protocol trace, identifying values removed'
          : 'Protocol trace, COMPLETE: contains identifiers and session data',
    )
    ..writeln();
  for (final message in messages) {
    out.writeln(_describe(message));
    if (message.error != null) {
      // The text of an error can quote a response.
      out.writeln(
        '  error: ${shareable ? message.error.runtimeType : message.error}',
      );
    }
    final http = message.http;
    if (http != null) {
      _writeBody(out, 'request', http.requestBody, shareable);
      if (http.responseBody != null) {
        _writeBody(out, 'response', http.responseBody!, shareable);
      }
    } else {
      if (!shareable) {
        for (final apdu in message.apdus) {
          out.writeln('  >> ${_hex(apdu.command)}');
          if (apdu.response != null) {
            out.writeln('  << ${_hex(apdu.response!)}');
          }
        }
      }
      _writeData(out, 'request', message.requestData, shareable);
      _writeData(out, 'response', message.responseData, shareable);
    }
    out.writeln();
  }
  return out.toString();
}

String _describe(TraceMessage message) {
  final time = message.first.time.toIso8601String();
  final elapsed = '${message.elapsed.inMilliseconds} ms';
  final http = message.http;
  if (http != null) {
    return '$time ${http.function} ${http.url.host} '
        'HTTP ${http.status ?? '-'} $elapsed';
  }
  final apdu = message.apdus.first;
  final sw = message.sw;
  final header = _hex(Uint8List.sublistView(apdu.command, 0, 4));
  return '$time ${message.name} [${apdu.source} ch ${apdu.channel}] $header '
      'SW ${sw == null ? '-' : hexStatusWord(sw)} $elapsed '
      '(${message.entries.length} APDU)';
}

void _writeData(
  StringBuffer out,
  String label,
  Uint8List data,
  bool shareable,
) {
  if (data.isEmpty) return;
  final function = es10Functions[trySingleTlv(data)?.tag];
  // Even the first bytes of a file are part of its content, so data that is
  // not a known message is reduced to its size.
  if (shareable && function == null) {
    out.writeln('  $label: ${data.length} bytes');
    return;
  }
  final showValues = !shareable || function!.shareable;
  out
    ..writeln('  $label:')
    ..write(outlineTlv(data, values: showValues, indent: '    '));
}

/// Result fields of an ES9+ answer; everything else is reduced to its size.
const Set<String> _shareableKeys = {'status', 'subjectCode', 'reasonCode'};

void _writeBody(StringBuffer out, String label, String body, bool shareable) {
  if (!shareable) {
    out.writeln('  $label: $body');
    return;
  }
  Object? summarize(String key, Object? value) => switch (value) {
    final Map<String, dynamic> map => {
      for (final e in map.entries) e.key: summarize(e.key, e.value),
    },
    final List<dynamic> list => '${list.length} items',
    final String text when !_shareableKeys.contains(key) =>
      '${text.length} characters',
    final num _ when !_shareableKeys.contains(key) => 'number',
    _ => value,
  };
  try {
    out.writeln('  $label: ${jsonEncode(summarize('', jsonDecode(body)))}');
  } on FormatException {
    out.writeln('  $label: ${body.length} characters');
  }
}

String _hex(Uint8List bytes) => HexUtils.bytesToHex(bytes).toUpperCase();
