import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/adapter/ble/foesim_claim.dart';
import 'package:nlpa2/utils/error_codes.dart';

final ack = Uint8List.fromList([0x02, 0x00, 0x00]);
final rejected = Uint8List.fromList([0x02, 0x02, 0x00, 0x69, 0x88]);
final id = Uint8List.fromList('abc123'.codeUnits);

void main() {
  final sent = <Uint8List>[];
  setUp(sent.clear);

  /// Answers from [replies] in order; null stands for no answer.
  FoesimClaimSender reader(List<Uint8List?> replies) => (payload) async {
    sent.add(payload);
    return replies[sent.length - 1] ??
        (throw AppException(AppErrorCode.ERROR_BLUETOOTH_TIMEOUT));
  };

  Future<bool> claim(List<Uint8List?> replies) =>
      claimFoesimReader(reader(replies), installId: 'abc123');

  test('documented claims match the protocol document', () {
    expect(documentedClaims, [
      [0x48, 0x46, 0x48, 0x50, 0x54, 0x37],
      [0x02, 0x04, 0x65, 0x53, 0x49, 0x4D, 0x00, 0x00],
    ]);
  });

  test('an acknowledged FOESIM exchange sends nothing else', () async {
    expect(await claim([rejected, ack]), isTrue);
    expect(sent, [foesimHello, id]);
  });

  test('a rejected install id falls back to the documented claim', () async {
    expect(await claim([ack, rejected, ack]), isTrue);
    expect(sent, [foesimHello, id, documentedClaims[0]]);
  });

  test('a reader that ignores the hello gets the documented claims', () async {
    expect(await claim([null, rejected, ack]), isTrue);
    expect(sent, [foesimHello, ...documentedClaims]);
  });

  test('a reader that only rejects is left for the card to decide', () async {
    expect(await claim([ack, rejected, rejected, rejected]), isFalse);
  });

  test('a silent reader reports the timeout', () async {
    await expectLater(
      claim([null, null, null]),
      throwsA(
        isA<AppException>().having(
          (e) => e.code,
          'code',
          AppErrorCode.ERROR_BLUETOOTH_TIMEOUT,
        ),
      ),
    );
  });

  test('a lost connection stops the claim', () async {
    await expectLater(
      claimFoesimReader((payload) async {
        sent.add(payload);
        throw AppException(AppErrorCode.ERROR_BLUETOOTH_CONNECT_FAILED);
      }, installId: 'abc123'),
      throwsA(isA<AppException>()),
    );
    expect(sent, hasLength(1));
  });
}
