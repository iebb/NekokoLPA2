import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/adapter/ble/red_ble_adapter.dart';
import 'package:nlpa2/adapter/euicc_adapter.dart';
import 'package:nlpa2/vowifi/apple_active_call.dart';
import 'package:nlpa2/vowifi/call_store.dart';
import 'package:nlpa2/vowifi/message_store.dart';
import 'package:nlpa2/vowifi/settings_store.dart';
import 'package:nlpa2/vowifi/vowifi_page.dart';
import 'package:nlpa2/vowifi/vowifi_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Messages extends VoWifiMessageStore {
  @override
  Future<List<Map<String, Object?>>> list([String? lineKey]) async => [];
}

class _Calls extends VoWifiCallStore {
  final states = <Object?>[];

  @override
  Future<void> record({
    required String lineKey,
    required Map<String, dynamic> call,
  }) async => states.add(call['state']);

  @override
  Future<void> finishActive({required String lineKey}) async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('test/sip');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final secrets = <String, String>{};
  late Map<String, dynamic> started;
  late VoWifiService service;
  late _Calls calls;
  late Reader reader;
  late RedBleAdapter adapter;
  var generation = 0;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    secrets.clear();
    started = {};
    adapter = RedBleAdapter();
    reader = Reader(id: 'sip-test', name: 'Reader', source: adapter);
    adapter.updateConnectedReader(reader);
    calls = _Calls();
    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'loadSecret':
          return secrets[call.arguments];
        case 'saveSecret':
          final entry = call.arguments as Map;
          secrets[entry['key'] as String] = entry['value'] as String;
          return null;
        case 'command':
          final values = jsonDecode(call.arguments as String) as Map;
          if (values['action'] != 'readCard') return '{}';
          generation = values['generation'] as int;
          return jsonEncode({'imsi': '001010000000000', 'iccid': 'card'});
        case 'start':
          started = Map.from(jsonDecode(call.arguments as String) as Map);
      }
      return '{}';
    });
    service = VoWifiService(
      adapter: adapter,
      reader: reader,
      channel: channel,
      messages: _Messages(),
      calls: calls,
    );
  });

  tearDown(() async {
    await service.stop();
    service.dispose();
    messenger.setMockMethodCallHandler(channel, null);
  });

  Future<void> emit(Map<String, Object?> status) =>
      messenger.handlePlatformMessage(
        channel.name,
        const StandardMethodCodec().encodeMethodCall(
          MethodCall(
            'event',
            jsonEncode({
              'type': 'status',
              'generation': generation,
              'phase': 'ready',
              'registered': true,
              ...status,
            }),
          ),
        ),
        (_) {},
      );

  const account = {
    'sip_enabled': 'true',
    'sip_server': 'sip.example.test',
    'sip_username': 'gateway',
    'sip_password': 'correct horse',
    'sip_forward_to': '100',
  };

  test(
    'the engine gets the account and preferences never the password',
    () async {
      await service.start(account);
      expect(started['sip'], {
        'enabled': true,
        'server': 'sip.example.test',
        'transport': 'udp',
        'username': 'gateway',
        'auth_user': '',
        'password': 'correct horse',
        'forward_to': '100',
        'allow_outgoing': false,
      });
      expect(started.keys.where((key) => key.startsWith('sip_')), isEmpty);
      final preferences = await SharedPreferences.getInstance();
      for (final key in preferences.getKeys()) {
        expect('${preferences.get(key)}', isNot(contains('correct horse')));
      }

      // A later connection needs nothing typed again.
      await service.stop();
      expect((await service.loadSettings())['sip_password'], 'correct horse');
      await service.start({});
      expect((started['sip'] as Map)['password'], 'correct horse');

      await service.stop();
      await service.start({'sip_enabled': 'false'});
      expect(started.containsKey('sip'), isFalse);
    },
  );

  test('a saved password is not offered to another account', () async {
    final store = VoWifiSettingsStore();
    await store.save('sip-test', account);
    secrets[VoWifiSettingsStore.secretKey('sip-test')] = 'correct horse';
    await store.save('card', {
      'sip_enabled': 'true',
      'sip_server': 'other.example.test',
      'sip_username': 'someone',
    });
    await service.start({});
    expect((started['sip'] as Map)['server'], 'other.example.test');
    expect((started['sip'] as Map)['password'], '');
  });

  test('media counters do not rewrite call history', () async {
    await service.start({});
    for (var packets = 0; packets < 40; packets++) {
      await emit({
        'call': {
          'state': 'active',
          'call_id': 'a',
          'peer': '888',
          'rtp_received': packets,
        },
      });
    }
    await emit({
      'call': {'state': 'ended', 'call_id': 'a', 'peer': '888'},
    });
    await pumpEventQueue();
    expect(calls.states, ['active', 'ended']);
  });

  testWidgets('a bridged call offers hang up but no phone controls', (
    tester,
  ) async {
    await tester.runAsync(() => service.start({}));
    await tester.pumpWidget(
      MaterialApp(
        home: VoWifiPage(adapter: adapter, reader: reader, service: service),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.runAsync(
      () => emit({
        'bridged': true,
        'sip': {'state': 'registered'},
        'call': {'state': 'active', 'call_id': 'b', 'peer': '888'},
      }),
    );
    await tester.pump();
    expect(find.byType(AppleActiveCall), findsNothing);
    expect(find.text('This call is on your SIP server'), findsOneWidget);
    expect(find.text('Hang up'), findsOneWidget);
    expect(find.text('Keypad'), findsNothing);
    expect(find.text('Connected to the SIP server'), findsOneWidget);

    await tester.runAsync(
      () => emit({
        'sip': {
          'state': 'failed',
          'error': 'The SIP server refused the user name or password',
        },
      }),
    );
    await tester.pump();
    expect(
      find.text('The SIP server refused the user name or password'),
      findsOneWidget,
    );
    await tester.runAsync(service.stop);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the settings sheet turns the bridge on and checks it', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390 * 3, 1600 * 3);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: VoWifiPage(adapter: adapter, reader: reader, service: service),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Connection settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('SIP bridge'));
    await tester.pumpAndSettle();
    final toggle = find.byKey(const ValueKey('vowifi-sip-enabled'));
    await tester.tap(toggle);
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(toggle).value, isTrue);
    final password = tester
        .widgetList<TextField>(find.byType(TextField))
        .where((field) => field.decoration?.labelText == 'Password')
        .single;
    expect(password.obscureText, isTrue);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Connect'));
    await tester.pumpAndSettle();
    expect(
      find.text('SIP server must be a host name or host:port'),
      findsOneWidget,
    );
    expect(started, isEmpty);
  });
}
