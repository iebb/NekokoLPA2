import 'dart:typed_data';

import 'package:logging/logging.dart';
import 'package:nlpa2/adapter/euicc_adapter.dart';
import 'package:nlpa2/devtools/dev_tools_target.dart';
import 'package:nlpa2/logic/profile_manager.dart';
import 'package:nlpa2/utils/hex_utils.dart';

const testEid = '89049032000000000000000000000042';

/// An eUICC behind the app's real channel code: it takes STORE DATA in blocks
/// and hands answers out through GET RESPONSE.
class FakeCard extends BaseAdapter {
  FakeCard() : super(Logger('FakeCard'));

  final Map<String, String> answers = {
    'BF3E035C015A': 'BF3E125A10$testEid',
    'BF2000':
        'BF20358203020300A916041481370F5125D0B1D408D4C3B232E6D25E795BEBFB'
        'AA16041481370F5125D0B1D408D4C3B232E6D25E795BEBFB',
    'BF2200':
        'BF227B810302030182030203008303241127840D81010A82040016274083027FE3'
        '8505067F36F7C086030F0100870302030088020398A916041481370F5125D0B1D4'
        '08D4C3B232E6D25E795BEBFBAA16041481370F5125D0B1D408D4C3B232E6D25E79'
        '5BEBFB9902064004030100000C0D4B4E2D42542D55502D30393234',
    'BF3C00': 'BF3C11810F6C70612E64732E67736D612E636F6D',
    // PPR1 and PPR2 for any operator, with the user's consent.
    'BF4300':
        'BF4315A0133011800205'
        '60A10730058003EEEEEE82020780',
    'BF2D0C5C0A5A4F9F709091929599B7':
        'BF2D37A035'
        'E31A5A0A989430000000000000219F70010191045465737499020640'
        'E3175A0A989430000000000000319F7001009105436166C3A9',
    'BF2800': 'BF2802A000',
  };

  /// Answers for requests whose contents vary, by their leading tag.
  final Map<String, String> answersByTag = {};
  final List<String> requests = [];
  final List<String> raw = [];
  final List<int> _request = [];
  List<int> _pending = [];
  bool connected = false;

  @override
  Stream<EuiccPortState> get stateStream => const Stream.empty();
  @override
  bool get requiresRefresh => false;
  @override
  String? get lastAtr => '3B9F96801FC78031A073BE21136743200718000001A5';
  @override
  Future<List<Reader>> listReaders({bool force = false}) async => const [];
  @override
  Future<void> connect(Reader reader) async => connected = true;
  @override
  Future<void> disconnect() async => connected = false;

  @override
  Future<Channel> openChannel({List<String>? aids}) async =>
      _FakeChannel(this, aids!.first);

  @override
  Future<Uint8List> sendRawApdu(Uint8List apdu) async {
    raw.add(HexUtils.bytesToHex(apdu).toUpperCase());
    final ins = apdu[1];
    if (ins == 0xC0) return _part(apdu[4] == 0 ? 256 : apdu[4]);
    if (ins != 0xE2) return _sw(0x9000);
    if (apdu[3] == 0) _request.clear();
    _request.addAll(apdu.sublist(5, 5 + apdu[4]));
    if (apdu[2] & 0x80 == 0) return _sw(0x9000);
    final request = HexUtils.bytesToHex(
      Uint8List.fromList(_request),
    ).toUpperCase();
    requests.add(request);
    final answer =
        answers[request] ??
        answersByTag.entries
            .where((entry) => request.startsWith(entry.key))
            .firstOrNull
            ?.value;
    if (answer == null) return _sw(0x6A88);
    _pending = HexUtils.hexToBytes(answer);
    return _sw(0x6100 | (_pending.length > 255 ? 0 : _pending.length));
  }

  Uint8List _part(int size) {
    // Never more than 64 bytes at a time, so answers arrive in parts.
    final count = [size, 64, _pending.length].reduce((a, b) => a < b ? a : b);
    final part = _pending.sublist(0, count);
    _pending = _pending.sublist(count);
    return Uint8List.fromList([
      ...part,
      if (_pending.isEmpty) ...[0x90, 0x00] else ...[0x61, _pending.length],
    ]);
  }

  static Uint8List _sw(int sw) => Uint8List.fromList([sw >> 8, sw & 0xFF]);
}

class _FakeChannel extends BaseChannel {
  _FakeChannel(FakeCard card, this.aid) : super(card, 1);

  @override
  final String aid;
}

class TestTarget {
  TestTarget({FakeCard? adapter}) : card = adapter ?? FakeCard() {
    target = DevToolsTarget(
      manager: ProfileManager(card),
      adapter: card,
      reader: Reader(id: 'fake', name: 'Test reader', source: card),
      onCardChanged: () => cardChanges++,
    );
  }

  final FakeCard card;
  late final DevToolsTarget target;
  int cardChanges = 0;
}
