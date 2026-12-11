import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/adapter/euicc_adapter.dart';
import 'package:nlpa2/adapter/omapi/omapi_adapter.dart';
import 'package:nlpa2/l10n/app_localizations.dart';
import 'package:nlpa2/logic/profile_manager.dart';
import 'package:nlpa2/models/euicc_profile.dart';
import 'package:nlpa2/pages/esim_transfer_page.dart';

class _FakeOmapiAdapter extends OmapiAdapter {
  int connects = 0;

  @override
  Future<void> connect(Reader reader) async => connects++;
}

class _FakeChannel extends BaseChannel {
  _FakeChannel(super.adapter, super.channelNumber);

  @override
  Future<void> close() async {}
}

class _LostAccessManager extends ProfileManager {
  _LostAccessManager(super.adapter);

  final enabled = <String>[];

  @override
  Future<Channel> openSession() async =>
      _FakeChannel(adapter as BaseAdapter, 1);

  @override
  Future<bool> enableProfile(String iccid, {Channel? useChannel}) async {
    enabled.add(iccid);
    throw Exception('TRANSMIT_FAILED');
  }
}

void main() {
  late _FakeOmapiAdapter adapter;
  late _LostAccessManager manager;

  setUp(() {
    adapter = _FakeOmapiAdapter();
    manager = _LostAccessManager(adapter);
  });

  // The page shows an indeterminate spinner, so it never settles.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> pumpPage(WidgetTester tester) async {
    final page = EsimTransferPage(
      manager: manager,
      adapter: adapter,
      reader: Reader(id: 'omapi:SIM1', name: 'SIM1', source: adapter),
      profile: EuiccProfile(
        iccid: '8952140000000000017',
        rawIccid: '8952140000000000017F',
        enabled: false,
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(
              context,
            ).push(MaterialPageRoute<bool>(builder: (_) => page)),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await settle(tester);
  }

  testWidgets('declining the profile switch leaves the card untouched', (
    tester,
  ) async {
    await pumpPage(tester);

    expect(find.text('Enable this profile first?'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await settle(tester);

    expect(find.byType(EsimTransferPage), findsNothing);
    expect(adapter.connects, 0);
    expect(manager.enabled, isEmpty);
  });

  testWidgets('a failed switch points the user to SIM Toolkit', (tester) async {
    await pumpPage(tester);

    await tester.tap(find.text('Enable and continue'));
    await settle(tester);

    expect(manager.enabled, ['8952140000000000017F']);
    expect(find.textContaining('SIM Toolkit'), findsOneWidget);
    expect(find.textContaining('TRANSMIT_FAILED'), findsOneWidget);
  });
}
