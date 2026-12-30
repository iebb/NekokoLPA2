import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/adapter/euicc_adapter.dart';
import 'package:nlpa2/adapter/se_hal_adapter.dart';
import 'package:nlpa2/l10n/app_localizations.dart';
import 'package:nlpa2/services/notification_service.dart';
import 'package:nlpa2/widgets/profiles_screen/profiles_header.dart';

void main() {
  testWidgets('the queue can always be reopened to resume delivery', (
    tester,
  ) async {
    final service = NotificationService();
    final reader = Reader(id: 'hal:SIM1', name: 'Test', source: SeHalAdapter());
    var visits = 0;
    service.isProcessing.value = true;
    service.isFetching.value = true;
    service.togglePause();
    addTearDown(() {
      service.isProcessing.value = false;
      service.isFetching.value = false;
      if (service.isPaused.value) service.togglePause();
    });
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ProfilesHeader(
            isWide: false,
            useTabs: false,
            isExtremelySmall: false,
            padding: 10,
            paddingV: 6,
            readers: [reader],
            selectedReader: reader,
            tabController: null,
            eid: '89049032000000000000000000000001',
            info2: null,
            showFullEid: false,
            downloadButtonKey1: GlobalKey(),
            downloadButtonKey2: GlobalKey(),
            onReaderChanged: (_) {},
            onReaderRemove: (_) {},
            onReaderOpen: () {},
            onDisconnect: () {},
            onToggleEidVisibility: () {},
            onEidContextMenu: (_) {},
            onSwitchMode: null,
            onDownload: () {},
            onBatchDownload: null,
            onRefreshNotifications: () {},
            onNotifications: () {
              visits++;
            },
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.byIcon(Icons.notifications_outlined));
    expect(visits, 1);
    service.isFetching.value = false;
    await tester.pump();
    await tester.tap(find.byIcon(Icons.notifications_outlined));
    expect(visits, 2);
  });
}
