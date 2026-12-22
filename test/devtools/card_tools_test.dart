import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/adapter/euicc_adapter.dart';
import 'package:nlpa2/devtools/apdu_command.dart';
import 'package:nlpa2/devtools/apdu_script_runner.dart';
import 'package:nlpa2/devtools/card_report.dart';
import 'package:nlpa2/devtools/es10_registry.dart';
import 'package:nlpa2/devtools/tlv_decoder_page.dart';
import 'package:nlpa2/models/asn1/rsp_definitions.g.dart';
import 'package:nlpa2/utils/hex_utils.dart';

import 'fake_card.dart';

void main() {
  group('card report', () {
    test('reads and explains every answer', () async {
      final test = TestTarget();
      final report = await readCardReport(test.target);
      Iterable<String> summary(String title) =>
          report.answers.firstWhere((a) => a.query.title == title).summary;

      expect(report.answers.where((a) => a.error != null), isEmpty);
      expect(summary('EID'), [testEid]);
      expect(summary('EuiccInfo2').first, contains('36.17.39'));
      expect(summary('Configured addresses').first, 'Default SM-DP+: none');
      expect(summary('Rules authorisation table'), [
        'PPR1 (cannot be disabled) + PPR2 (cannot be deleted): '
            'any operator, user consent required',
      ]);
      expect(summary('Profiles'), [
        'Test: enabled, PPR1 (cannot be disabled)',
        'Café: disabled',
      ]);
      expect(summary('Pending notifications'), ['None']);
      expect(report.roundTrips, hasLength(10));
    });

    test('a function the card lacks does not stop the others', () async {
      final test = TestTarget()..card.answers.remove('BF4300');
      final report = await readCardReport(test.target);
      expect(report.answers.where((a) => a.error != null), hasLength(1));
      expect(report.answers.last.error, isNull);
    });

    test('only the complete text holds identifiers', () async {
      final report = await readCardReport(TestTarget().target);
      final shared = report.toText(shareable: true);
      expect(shared, isNot(contains(testEid)));
      expect(shared, isNot(contains('98943000')));
      expect(shared, isNot(contains('Test reader')));
      expect(shared, contains('36.17.39'));
      expect(report.toText(shareable: false), contains(testEid));
    });
  });

  group('console', () {
    test('runs a script on one channel and stops at an error', () async {
      final test = TestTarget();
      final results = <ApduResult>[];
      await runApduScript(
        test.target,
        parseApduScript(
          'BF3E035C015A\nBF7F00\nBF2200',
          target: ApduTarget.isdr,
        ),
        target: ApduTarget.isdr,
        stopOnError: true,
        onResult: results.add,
      );
      expect(results.map((r) => r.sw), [0x9000, 0x6A88]);
      expect(results.first.ok, isTrue);
      expect(
        HexUtils.bytesToHex(results.first.data),
        contains(testEid.toLowerCase()),
      );
      // The channel is closed again.
      expect(test.card.raw.last, startsWith('00708001'));
    });

    test('sends to the basic channel without opening another', () async {
      final test = TestTarget();
      await runApduScript(
        test.target,
        parseApduScript('00A40004023F00', target: ApduTarget.basic),
        target: ApduTarget.basic,
        stopOnError: true,
        onResult: (_) {},
      );
      expect(test.card.raw, ['00A40004023F0000']);
    });

    test('is refused rather than queued while the reader is busy', () async {
      final test = TestTarget();
      final hold = test.card.runExclusive(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await expectLater(
        readCardReport(test.target),
        throwsA(isA<ReaderBusyException>()),
      );
      await hold;
      expect(test.card.raw, isEmpty);
    });
  });

  test('sets and clears the default SM-DP+', () async {
    final test = TestTarget();
    test.card.answers.addAll({
      'BF3F128010736D64702E6578616D706C652E636F6D': 'BF3F03800100',
      'BF3F028000': 'BF3F03800108',
    });
    await test.target.manager.setDefaultSmdpAddress('smdp.example.com');
    await expectLater(
      test.target.manager.setDefaultSmdpAddress(''),
      throwsA(
        isA<Exception>().having(
          (e) => '$e',
          'text',
          contains(
            SetDefaultDpAddressResponse_setDefaultDpAddressResult
                .unsupportedCiPKId
                .name,
          ),
        ),
      ),
    );
    expect(isValidSmdpAddress(''), isTrue);
    expect(isValidSmdpAddress('smdp.example.com:8443'), isTrue);
    expect(isValidSmdpAddress('https://smdp.example.com'), isFalse);
    expect(isValidSmdpAddress('smdp example.com'), isFalse);
  });

  group('decoder', () {
    test('takes hex and Base64', () {
      expect(parseBinaryText('BF 20:00'), [0xBF, 0x20, 0x00]);
      expect(parseBinaryText('vyAA'), [0xBF, 0x20, 0x00]);
      expect(parseBinaryText('not *data*'), isNull);
      expect(parseBinaryText(''), isNull);
    });

    test('explains identifiers, text and object identifiers', () {
      String? describe(String hex) => describeTlvValue(
        tryParseTlv(Uint8List.fromList(HexUtils.hexToBytes(hex)))!.single,
      );
      expect(
        describe('5A0A98943000000000000021'),
        'ICCID 89490300000000000012',
      );
      expect(describe('5A10$testEid'), 'EID $testEid');
      expect(describe('9105436166C3A9'), '"Café"');
      expect(describe('06072A8648CE3D0201'), '1.2.840.10045.2.1');
    });

    test('cut-off input is not read as something shorter', () {
      expect(tryParseTlv(HexUtils.hexToBytes('BF3E125A10')), isNull);
      expect(
        decodeEs10(HexUtils.hexToBytes('BF3E12'), isResponse: true),
        isNull,
      );
    });
  });
}
