import 'dart:typed_data';

import '../utils/hex_utils.dart';
import 'es10_registry.dart';

/// Where console commands go.
enum ApduTarget {
  /// A logical channel with the ISD-R selected, as the app itself uses.
  isdr,

  /// A logical channel with an application of the user's choice selected.
  customAid,

  /// Channel 0, for readers that expose it.
  basic,
}

class ApduScriptException implements Exception {
  const ApduScriptException(this.line, this.message);

  final int line;
  final String message;

  @override
  String toString() => 'Line $line: $message';
}

class ApduCommand {
  const ApduCommand({
    required this.cla,
    required this.ins,
    required this.p1,
    required this.p2,
    this.data,
    this.le,
    this.line = 1,
  });

  final int cla;
  final int ins;
  final int p1;
  final int p2;
  final Uint8List? data;
  final int? le;
  final int line;

  /// ES10 functions travel as STORE DATA to the ISD-R.
  factory ApduCommand.es10(Uint8List payload, {int line = 1}) => ApduCommand(
    cla: 0x80,
    ins: 0xE2,
    p1: 0x91,
    p2: 0x00,
    data: payload,
    line: line,
  );

  /// Parses one command in short or extended form.
  factory ApduCommand.parse(Uint8List bytes, {int line = 1}) {
    if (bytes.length < 4) {
      throw ApduScriptException(line, 'an APDU has at least 4 bytes');
    }
    ApduCommand build(Uint8List? data, int? le) => ApduCommand(
      cla: bytes[0],
      ins: bytes[1],
      p1: bytes[2],
      p2: bytes[3],
      data: data,
      le: le,
      line: line,
    );

    if (bytes.length == 4) return build(null, null);
    if (bytes.length == 5) return build(null, bytes[4]);

    final extended = bytes[4] == 0;
    if (extended && bytes.length < 7) {
      throw ApduScriptException(line, 'incomplete extended length');
    }
    final length = extended ? (bytes[5] << 8) | bytes[6] : bytes[4];
    final start = extended ? 7 : 5;
    if (extended && bytes.length == 7) return build(null, length);

    final trailing = bytes.length - start - length;
    final leSize = extended ? 2 : 1;
    if (trailing != 0 && trailing != leSize) {
      throw ApduScriptException(
        line,
        'Lc says $length data bytes, but ${bytes.length - start} follow',
      );
    }
    final data = Uint8List.fromList(bytes.sublist(start, start + length));
    if (trailing == 0) return build(data, null);
    final le = extended
        ? (bytes[bytes.length - 2] << 8) | bytes.last
        : bytes.last;
    // An Le asking for everything is what the transport does anyway, and one
    // reader cannot carry Lc and Le together.
    return build(data, le == 0 ? null : le);
  }

  String get header =>
      HexUtils.bytesToHex(Uint8List.fromList([cla, ins, p1, p2])).toUpperCase();

  String get name => describeApdu(ins, data);
}

/// Names a command by its instruction, or by the ES10 function it carries.
String describeApdu(int ins, Uint8List? data) {
  if (ins == 0xE2 && data != null) {
    final nodes = tryParseTlv(data);
    if (nodes != null && nodes.isNotEmpty) return es10Name(nodes.first.tag);
    // A bound profile package is sent with its outer header on its own.
    if (data.length > 1 && data[0] == 0xBF) {
      return es10Name(data[0] << 8 | data[1]);
    }
    if (data.isNotEmpty && const [0xA0, 0xA1, 0xA2, 0xA3].contains(data[0])) {
      return es10Name(data[0]);
    }
    return 'STORE DATA';
  }
  if (ins == 0xA4 && data != null && data.isNotEmpty) {
    return 'SELECT ${HexUtils.bytesToHex(data).toUpperCase()}';
  }
  return _instructions[ins] ??
      'INS ${ins.toRadixString(16).toUpperCase().padLeft(2, '0')}';
}

const Map<int, String> _instructions = {
  0x10: 'TERMINAL PROFILE',
  0x12: 'FETCH',
  0x14: 'TERMINAL RESPONSE',
  0x20: 'VERIFY PIN',
  0x70: 'MANAGE CHANNEL',
  0x88: 'AUTHENTICATE',
  0xA4: 'SELECT',
  0xAA: 'TERMINAL CAPABILITY',
  0xB0: 'READ BINARY',
  0xB2: 'READ RECORD',
  0xC0: 'GET RESPONSE',
  0xC2: 'ENVELOPE',
  0xCA: 'GET DATA',
  0xCB: 'GET DATA',
  0xD6: 'UPDATE BINARY',
  0xDC: 'UPDATE RECORD',
  0xE2: 'STORE DATA',
  0xF2: 'STATUS',
};

const Set<int> _readInstructions = {0xA4, 0xB0, 0xB2, 0xC0, 0xCA, 0xCB, 0xF2};

/// Parses a script with one command per line.
///
/// Blank lines and text after `#` are ignored. For the ISD-R a line may be a
/// bare ES10 request such as `BF2000`, which is wrapped in STORE DATA.
List<ApduCommand> parseApduScript(String script, {required ApduTarget target}) {
  final commands = <ApduCommand>[];
  final lines = script.split('\n');
  for (var i = 0; i < lines.length; i++) {
    final hex = lines[i].split('#').first.replaceAll(RegExp(r'[\s:]'), '');
    if (hex.isEmpty) continue;
    final line = i + 1;
    if (!RegExp(r'^[0-9a-fA-F]+$').hasMatch(hex)) {
      throw ApduScriptException(line, 'not hexadecimal');
    }
    if (hex.length.isOdd) {
      throw ApduScriptException(line, 'odd number of hex digits');
    }
    final bytes = HexUtils.hexToBytes(hex);
    if (target == ApduTarget.isdr &&
        bytes[0] == 0xBF &&
        trySingleTlv(bytes) != null) {
      commands.add(ApduCommand.es10(bytes, line: line));
    } else {
      commands.add(ApduCommand.parse(bytes, line: line));
    }
  }
  if (commands.isEmpty) {
    throw const ApduScriptException(1, 'enter at least one command');
  }
  return commands;
}

/// What each command does to the card. Anything not known to only read counts
/// as a change.
List<CardEffect> classifyApduScript(
  List<ApduCommand> commands, {
  required ApduTarget target,
}) {
  // ES10 tags mean something only while the ISD-R is selected.
  var isdrSelected = target == ApduTarget.isdr;
  return [
    for (final command in commands)
      () {
        if (command.ins == 0xA4) isdrSelected = false;
        if (_readInstructions.contains(command.ins)) return CardEffect.read;
        if (command.ins != 0xE2 || !isdrSelected) return CardEffect.change;
        final node = command.data == null ? null : trySingleTlv(command.data!);
        final effect = node == null ? null : es10Functions[node.tag]?.effect;
        final wholeMessage = command.p1 & 0x80 != 0 && command.p2 == 0;
        if (effect == CardEffect.erase) return CardEffect.erase;
        return wholeMessage && effect == CardEffect.read
            ? CardEffect.read
            : CardEffect.change;
      }(),
  ];
}
