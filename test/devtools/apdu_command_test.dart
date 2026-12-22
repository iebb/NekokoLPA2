import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/devtools/apdu_command.dart';
import 'package:nlpa2/devtools/es10_registry.dart';
import 'package:nlpa2/utils/hex_utils.dart';

void main() {
  List<ApduCommand> parse(
    String script, [
    ApduTarget target = ApduTarget.basic,
  ]) => parseApduScript(script, target: target);
  List<CardEffect> effects(
    String script, [
    ApduTarget target = ApduTarget.isdr,
  ]) => classifyApduScript(parse(script, target), target: target);

  group('parsing', () {
    test('reads every short and extended form', () {
      expect(parse('00A40400').single.data, isNull);
      expect(parse('00B000000A').single.le, 10);
      final withData = parse('00A40004023F00').single;
      expect(HexUtils.bytesToHex(withData.data!), '3f00');
      expect(withData.le, isNull);
      expect(parse('00A40004023F0010').single.le, 0x10);
      expect(parse('00B00000000200').single.le, 0x200);
      final extended = parse('80E29100000003BF20000100').single;
      expect(HexUtils.bytesToHex(extended.data!), 'bf2000');
      expect(extended.le, 0x100);
    });

    test('ignores comments, blank lines and separators', () {
      final commands = parse(
        '# setup\n\n00 A4 00 04 02 3F 00 # MF\n00:B0:00:00:0A',
      );
      expect(commands.map((c) => c.line), [3, 4]);
    });

    test('names the line that is wrong', () {
      Matcher failsOn(int line) => throwsA(
        isA<ApduScriptException>().having((e) => e.line, 'line', line),
      );
      expect(() => parse('00B000000A\nxyz'), failsOn(2));
      expect(() => parse('00B000000'), failsOn(1));
      expect(() => parse('00A400'), failsOn(1));
      expect(() => parse('00A40004023F'), failsOn(1));
      expect(() => parse('  # nothing'), failsOn(1));
    });

    test('wraps a bare ES10 request only for the ISD-R', () {
      // These bytes are also a well-formed APDU.
      final wrapped = parse('BF3E035C015A', ApduTarget.isdr).single;
      expect(wrapped.header, '80E29100');
      expect(wrapped.name, 'GetEID');
      expect(parse('BF3E035C015A').single.header, 'BF3E035C');
    });
  });

  group('effect', () {
    test('known reads need no confirmation', () {
      expect(effects('BF2200\n80E2910003BF2800'), [
        CardEffect.read,
        CardEffect.read,
      ]);
      expect(effects('00A40004023F00\n00B000000A', ApduTarget.basic), [
        CardEffect.read,
        CardEffect.read,
      ]);
    });

    test('changes and erasures are told apart', () {
      expect(effects('BF3F028000'), [CardEffect.change]);
      expect(effects('BF3404820205E0'), [CardEffect.erase]);
      expect(effects('0020000108FFFFFFFFFFFFFFFF', ApduTarget.basic), [
        CardEffect.change,
      ]);
    });

    test('anything unclear counts as a change', () {
      // A first block, an unknown message, trailing data, another application.
      expect(effects('80E2110003BF2200'), [CardEffect.change]);
      expect(effects('BF7F00'), [CardEffect.change]);
      expect(effects('80E2910006BF2200BF2200'), [CardEffect.change]);
      expect(effects('80E2910003BF2200', ApduTarget.customAid), [
        CardEffect.change,
      ]);
      expect(effects('00A4040005A000000001\nBF2200'), [
        CardEffect.read,
        CardEffect.change,
      ]);
    });
  });
}
