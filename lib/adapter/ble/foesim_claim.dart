import 'dart:typed_data';

import '../../utils/error_codes.dart';

/// Sends one cmd 0x02 payload and returns the reader's complete frame.
typedef FoesimClaimSender = Future<Uint8List> Function(Uint8List payload);

/// Claims sent by the FOESIM app: a hello, then the caller's install id.
final Uint8List foesimHello = Uint8List.fromList(<int>[
  0x02,
  0x05,
  ...'eSIM-H'.codeUnits,
]);

/// Single-frame claims from the 7eSIM reader protocol document, version 1.0.
/// It gives the first in its quick start and the second in its command table.
final List<Uint8List> documentedClaims = <Uint8List>[
  Uint8List.fromList('HFHPT7'.codeUnits),
  Uint8List.fromList(<int>[0x02, 0x04, ...'eSIM'.codeUnits, 0x00, 0x00]),
];

/// Unlocks the reader's card channel, and returns whether it acknowledged.
///
/// The FOESIM exchange goes first; a reader that rejects or ignores it is
/// offered each documented claim. A reader that answered without ever
/// acknowledging may still serve the card, so that returns false. One that
/// never answered at all throws the last timeout.
Future<bool> claimFoesimReader(
  FoesimClaimSender send, {
  required String installId,
}) async {
  var answered = false;
  AppException? timeout;

  Future<Uint8List?> attempt(Uint8List payload) async {
    try {
      final frame = await send(payload);
      answered = true;
      return frame;
    } on AppException catch (error) {
      if (error.code != AppErrorCode.ERROR_BLUETOOTH_TIMEOUT) rethrow;
      timeout = error;
      return null;
    }
  }

  if (await attempt(foesimHello) != null) {
    final id = Uint8List.fromList(installId.codeUnits);
    if (_acknowledged(await attempt(id))) return true;
  }
  for (final claim in documentedClaims) {
    if (_acknowledged(await attempt(claim))) return true;
  }
  if (!answered) throw timeout!;
  return false;
}

/// An accepted claim is answered with an empty cmd 0x02 frame: 02 00 00.
bool _acknowledged(Uint8List? frame) =>
    frame != null &&
    frame.length == 3 &&
    frame[0] == 0x02 &&
    frame[1] == 0 &&
    frame[2] == 0;
