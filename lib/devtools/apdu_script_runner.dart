import 'dart:typed_data';

import '../adapter/euicc_adapter.dart';
import '../utils/hex_utils.dart';
import 'apdu_command.dart';
import 'dev_tools_target.dart';
import 'es10_registry.dart';

class ApduResult {
  const ApduResult({
    required this.command,
    required this.elapsed,
    this.response,
    this.error,
  });

  final ApduCommand command;
  final Duration elapsed;
  final Uint8List? response;
  final Object? error;

  int? get sw {
    final r = response;
    if (r == null || r.length < 2) return null;
    return r[r.length - 2] << 8 | r[r.length - 1];
  }

  Uint8List get data {
    final r = response;
    if (r == null || r.length < 2) return Uint8List(0);
    return Uint8List.sublistView(r, 0, r.length - 2);
  }

  bool get ok {
    final value = sw;
    return error == null &&
        value != null &&
        const [0x90, 0x91, 0x61, 0x62].contains(value >> 8);
  }

  String toText() {
    final status = sw;
    return [
      '> ${command.header}'
          '${command.data == null ? '' : ' ${HexUtils.bytesToHex(command.data!).toUpperCase()}'}',
      if (error != null) '! $error',
      if (data.isNotEmpty) '< ${HexUtils.bytesToHex(data).toUpperCase()}',
      if (status != null)
        '  ${hexStatusWord(status)} ${describeStatusWord(status)} '
            '(${elapsed.inMilliseconds} ms)',
    ].join('\n');
  }
}

/// Sends [commands] in order on one channel, which stays selected for the
/// whole script and is closed after it.
Future<void> runApduScript(
  DevToolsTarget devTarget,
  List<ApduCommand> commands, {
  required ApduTarget target,
  required bool stopOnError,
  required void Function(ApduResult result) onResult,
  String? aid,
  bool Function()? isCancelled,
}) {
  return devTarget.withCard(() async {
    final channel = await _open(devTarget, target, aid);
    try {
      for (final command in commands) {
        if (isCancelled?.call() ?? false) return;
        final watch = Stopwatch()..start();
        ApduResult result;
        try {
          final response = await channel.transmit(
            command.cla,
            command.ins,
            command.p1,
            command.p2,
            command.data,
            command.le,
          );
          result = ApduResult(
            command: command,
            elapsed: watch.elapsed,
            response: response,
          );
        } catch (e) {
          result = ApduResult(
            command: command,
            elapsed: watch.elapsed,
            error: e,
          );
        }
        onResult(result);
        if (stopOnError && !result.ok) return;
      }
    } finally {
      await channel.close();
    }
  });
}

Future<Channel> _open(
  DevToolsTarget devTarget,
  ApduTarget target,
  String? aid,
) async {
  switch (target) {
    case ApduTarget.isdr:
      return devTarget.manager.openSession();
    case ApduTarget.customAid:
      return devTarget.adapter.openChannel(aids: [aid!]);
    case ApduTarget.basic:
      final adapter = devTarget.adapter;
      if (adapter is! BaseAdapter || !devTarget.reader.source.supportsRawApdu) {
        throw UnsupportedError('This reader does not expose the basic channel');
      }
      return BaseChannel(adapter, 0);
  }
}
