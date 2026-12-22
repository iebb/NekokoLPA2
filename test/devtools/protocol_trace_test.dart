import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/devtools/protocol_trace.dart';
import 'package:nlpa2/settings/app_settings.dart';
import 'package:nlpa2/utils/hex_utils.dart';

import 'fake_card.dart';

void main() {
  final trace = ProtocolTrace.instance;

  setUp(() async {
    await AppSettings().setDeveloperModeEnabled(true);
    trace
      ..paused = false
      ..clear();
  });
  tearDownAll(() => AppSettings().setDeveloperModeEnabled(false));

  test('puts a split command and its split answer back together', () async {
    final test = TestTarget();
    // Long enough for several STORE DATA blocks.
    final long = HexUtils.hexToBytes('BF2982012C90820128${'41' * 296}');
    test.card.answers[HexUtils.bytesToHex(long).toUpperCase()] = 'BF2903800100';
    final channel = await test.target.manager.openSession();
    await test.target.manager.transmitLogicalApdu(channel, long);
    await test.target.manager.transmitLogicalApdu(
      channel,
      HexUtils.hexToBytes('BF2200'),
    );

    final messages = groupTrace(trace.entries);
    expect(messages.map((m) => m.name), ['SetNickname', 'GetEuiccInfo2']);
    expect(messages.first.requestData, long);
    expect(HexUtils.bytesToHex(messages.first.responseData), 'bf2903800100');
    expect(messages.first.entries.length, greaterThan(2));
    // The answer is longer than one 64 byte part.
    expect(
      HexUtils.bytesToHex(messages.last.responseData).toUpperCase(),
      test.card.answers['BF2200'],
    );
    expect(messages.last.sw, 0x9000);
    expect(messages.any((m) => m.failed), isFalse);
  });

  test('a repeat with the corrected Le is the same message', () {
    ApduExchange exchange(String command, String response) => ApduExchange(
      source: 'x',
      command: HexUtils.hexToBytes(command),
      response: HexUtils.hexToBytes(response),
      time: DateTime(2026),
      elapsed: Duration.zero,
    );
    final messages = groupTrace([
      exchange('00B0000000', '6C0A'),
      exchange('00B000000A', '000102030405060708099000'),
      exchange('00B000000A', '000102030405060708099000'),
    ]);
    expect(messages, hasLength(2));
    expect(messages.first.responseData, hasLength(10));
  });

  test('records nothing outside Developer Mode or while paused', () async {
    final command = Uint8List.fromList([0, 0xF2, 0, 0]);
    Future<Uint8List> send() async => Uint8List.fromList([0x90, 0]);
    trace.paused = true;
    await trace.captureApdu('x', command, send);
    trace.paused = false;
    await AppSettings().setDeveloperModeEnabled(false);
    await trace.captureApdu('x', command, send);
    expect(trace.entries, isEmpty);
  });

  test('records a transport error and passes it on', () async {
    await expectLater(
      trace.captureApdu(
        'x',
        Uint8List.fromList([0, 0xF2, 0, 0]),
        () async => throw StateError('gone'),
      ),
      throwsStateError,
    );
    expect(groupTrace(trace.entries).single.failed, isTrue);
  });

  test('stays within its limits', () async {
    final small = ProtocolTrace(
      maxEntries: 3,
      maxBytes: 100,
      isEnabled: () => true,
    );
    for (var i = 0; i < 10; i++) {
      await small.captureApdu(
        'x',
        Uint8List.fromList([0, 0xB0, 0, i]),
        () async => Uint8List(i == 9 ? 60 : 10),
      );
    }
    expect(small.entries.length, 3);
    await small.captureApdu(
      'x',
      Uint8List.fromList([0, 0xB0, 0, 99]),
      () async => Uint8List(90),
    );
    expect(small.entries.length, 1);
  });

  test('the shareable export leaves identifying values out', () async {
    final test = TestTarget();
    final channel = await test.target.manager.openSession();
    for (final request in test.card.answers.keys.toList()) {
      await test.target.manager.transmitLogicalApdu(
        channel,
        HexUtils.hexToBytes(request),
      );
    }
    // A file read is not a known message.
    trace.add(
      ApduExchange(
        source: 'x',
        command: HexUtils.hexToBytes('00B000000A'),
        response: HexUtils.hexToBytes('989430000000000000219000'),
        time: DateTime(2026),
        elapsed: Duration.zero,
      ),
    );
    trace.add(
      HttpExchange(
        url: Uri.parse(
          'https://smdp.example.com/gsma/rsp2/es9plus/authenticateClient',
        ),
        requestBody: '{"transactionId":"SECRETTX"}',
        status: 200,
        responseBody:
            '{"header":{"functionExecutionStatus":{"status":"Failed",'
            '"statusCodeData":{"subjectCode":"8.2.6","reasonCode":"3.8",'
            '"message":"code MATCHINGID refused"}}},"smdpSigned2":"QUJD"}',
        error: Exception('body MATCHINGID'),
        time: DateTime(2026),
        elapsed: Duration.zero,
      ),
    );

    final messages = groupTrace(trace.entries);
    final shared = exportTrace(messages, shareable: true);
    for (final secret in [
      testEid,
      '98943000000000000021',
      '989430',
      '54657374', // the provider's name
      'SECRETTX',
      'MATCHINGID',
      'QUJD',
    ]) {
      expect(shared, isNot(contains(secret)), reason: secret);
    }
    // What makes it useful is still there.
    for (final kept in [
      'GetEID',
      '5A [16]',
      'GetEuiccInfo2',
      '83 [3] 241127',
      '8.2.6',
      '3.8',
      'SW 9000',
    ]) {
      expect(shared, contains(kept));
    }

    final complete = exportTrace(messages, shareable: false);
    expect(complete, contains(testEid));
    expect(complete, contains('SECRETTX'));
    expect(complete, contains('COMPLETE'));
  });
}
