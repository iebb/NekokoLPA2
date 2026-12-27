import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/adapter/omapi/omapi_adapter.dart';
import 'package:nlpa2/utils/apdu_exception.dart';
import 'package:nlpa2/utils/error_codes.dart';
import 'package:nlpa2/utils/hex_utils.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const native = MethodChannel('ee.nekoko.omapi_plugin');
  const aid = 'A0000005591010FFFFFFFF8900000100';
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late OmapiAdapter adapter;
  late List<MethodCall> calls;
  late List<Object> responses;
  String? deniedMethod;
  bool busy = false;

  setUp(() async {
    adapter = OmapiAdapter();
    calls = [];
    responses = [];
    busy = false;
    deniedMethod = null;
    messenger.setMockMethodCallHandler(native, (call) async {
      calls.add(call);
      if (call.method == 'openChannel' && busy) {
        throw PlatformException(code: 'BUSY');
      }
      if (call.method == 'transmitOnChannel' && responses.isNotEmpty) {
        final next = responses.removeAt(0);
        if (next is PlatformException) throw next;
        return next;
      }
      if (call.method == deniedMethod) {
        throw PlatformException(code: 'AccessControlException');
      }
      return switch (call.method) {
        'listReaders' => ['SIM1', 'SIM2'],
        'connect' => {'atr': '3B00'},
        'openChannel' => {
          'success': true,
          'aid': aid,
          'selectResponse': '6F009000',
        },
        'transmitOnChannel' => '9000',
        _ => true,
      };
    });
    final reader = (await adapter.listReaders()).last;
    expect(reader.id, 'omapi:SIM2');
    await adapter.connect(reader);
    expect(calls.last.arguments['reader'], 'SIM2');
    expect(adapter.lastAtr, '3B00');
  });

  tearDown(() async {
    await adapter.disconnect();
    messenger.setMockMethodCallHandler(native, null);
  });

  test(
    'SELECT reuses the native response across mixed-case AID handles',
    () async {
      final first = await adapter.openChannel(aids: [aid]);
      final second = await adapter.openChannel(aids: [aid.toLowerCase()]);
      for (final handle in [first, second]) {
        final select = await handle.transmit(
          0,
          0xA4,
          4,
          0,
          HexUtils.hexToBytes(aid),
        );
        expect(select, [0x6F, 0, 0x90, 0]);
        await handle.close();
      }
      expect(calls.where((call) => call.method == 'openChannel'), hasLength(1));
      expect(
        calls.where((call) => call.method == 'transmitOnChannel'),
        isEmpty,
      );
    },
  );

  test('busy card leaves other logical channels untouched', () async {
    final handle = await adapter.openChannel();
    busy = true;
    calls.clear();
    await expectLater(
      handle.transmit(0, 0xA4, 4, 0, HexUtils.hexToBytes(aid)),
      throwsA(isA<CardBusyException>()),
    );
    expect(calls.map((c) => c.method), ['openChannel']);
    await handle.close();
  });

  test('reopens once if the first APDU has not been sent', () async {
    final handle = await adapter.openChannel(aids: [aid]);
    calls.clear();
    responses.add(PlatformException(code: 'CHANNEL_NOT_FOUND'));
    expect(await handle.transmit(0x80, 0xCA, 0, 0), [0x90, 0]);
    expect(calls.map((c) => c.method), [
      'transmitOnChannel',
      'openChannel',
      'transmitOnChannel',
    ]);
    await handle.close();
  });

  test(
    'losing the channel during GET RESPONSE never replays a command',
    () async {
      final handle = await adapter.openChannel(aids: [aid]);
      calls.clear();
      responses.addAll(['6101', PlatformException(code: 'CHANNEL_NOT_FOUND')]);
      await expectLater(
        handle.transmit(0x80, 0xCA, 0, 0),
        throwsA(
          isA<PlatformException>().having(
            (error) => error.code,
            'code',
            'CHANNEL_NOT_FOUND',
          ),
        ),
      );
      expect(calls.map((c) => c.method), [
        'transmitOnChannel',
        'transmitOnChannel',
      ]);
      expect(
        (calls.last.arguments['apdu'] as String).substring(2, 4).toUpperCase(),
        'C0',
      );
      await handle.close();
    },
  );

  for (final method in ['openChannel', 'transmitOnChannel']) {
    test(
      'access denial during $method surfaces without retry or cleanup',
      () async {
        final handle = await adapter.openChannel();
        deniedMethod = method;
        calls.clear();
        final select = handle.transmit(0, 0xA4, 4, 0, HexUtils.hexToBytes(aid));
        if (method == 'transmitOnChannel') await select;
        await expectLater(
          method == 'openChannel' ? select : handle.transmit(0x80, 0xCA, 0, 0),
          throwsA(
            isA<AppException>().having(
              (e) => e.code,
              'code',
              AppErrorCode.ERROR_OMAPI_PERMISSION_DENIED,
            ),
          ),
        );
        expect(calls.where((call) => call.method == method), hasLength(1));
        expect(calls.where((call) => call.method == 'closeChannels'), isEmpty);
        await handle.close();
      },
    );
  }
}
