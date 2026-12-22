import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logging/logging.dart';
import 'package:nlpa2/devtools/apdu_console_page.dart';
import 'package:nlpa2/devtools/card_report_page.dart';
import 'package:nlpa2/devtools/dev_tools_page.dart';
import 'package:nlpa2/devtools/dev_tools_target.dart';
import 'package:nlpa2/l10n/app_localizations.dart';
import 'package:nlpa2/pages/app_logs_page.dart';
import 'package:nlpa2/services/log_buffer.dart';

import 'fake_card.dart';

void main() {
  Future<void> open(WidgetTester tester, Widget page) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: page,
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a command that may change the card is sent only on consent', (
    tester,
  ) async {
    final test = TestTarget();
    await open(tester, ApduConsolePage(target: test.target));
    await tester.enterText(find.byType(TextField), 'BF3404820205E0');
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(find.text('Erase from the card?'), findsOneWidget);
    expect(find.text('Line 1: eUICCMemoryReset'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(test.card.raw, isEmpty);

    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Erase'));
    await tester.pumpAndSettle();
    expect(test.card.requests, ['BF3404820205E0']);
    expect(test.cardChanges, 1);
  });

  testWidgets('a read is sent at once and shown decoded', (tester) async {
    final test = TestTarget();
    await open(tester, ApduConsolePage(target: test.target));
    await tester.enterText(find.byType(TextField), 'BF3E035C015A');
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(find.text('GetEID'), findsOneWidget);
    expect(find.textContaining('9000  OK'), findsOneWidget);
    expect(test.cardChanges, 0);
  });

  testWidgets('a mistake is reported without touching the card', (
    tester,
  ) async {
    final test = TestTarget();
    await open(tester, ApduConsolePage(target: test.target));
    await tester.enterText(find.byType(TextField), 'BF2200\nhello');
    await tester.tap(find.text('Send'));
    await tester.pumpAndSettle();
    expect(find.text('Line 2: not hexadecimal'), findsOneWidget);
    expect(test.card.raw, isEmpty);
  });

  testWidgets('copying a report asks which form', (tester) async {
    final copied = <String>[];
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        copied.add((call.arguments as Map)['text'] as String);
      }
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );

    await open(tester, CardReportPage(target: TestTarget().target));
    await tester.tap(find.byTooltip('Copy report'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('For sharing'));
    await tester.pumpAndSettle();
    expect(copied.single, isNot(contains(testEid)));
    expect(copied.single, contains('GetEuiccInfo2'.substring(3)));
  });

  testWidgets('card tools need a reader', (tester) async {
    DevToolsTarget.resolver = null;
    await open(tester, const DevToolsPage());
    await tester.tap(find.text('APDU console'));
    await tester.pumpAndSettle();
    expect(find.byType(ApduConsolePage), findsNothing);
    expect(find.text('No reader selected'), findsOneWidget);
  });

  testWidgets('logs can be searched and limited to errors', (tester) async {
    LogBuffer().init();
    Logger.root.level = Level.ALL;
    Logger('Alpha').info('first line');
    Logger('Beta').severe('second line');
    await open(tester, const AppLogsPage());
    Finder line(String text) => find.textContaining(text, findRichText: true);
    expect(line('first line'), findsWidgets);

    await tester.enterText(find.byType(TextField), 'beta');
    await tester.pumpAndSettle();
    expect(line('first line'), findsNothing);
    expect(line('second line'), findsWidgets);

    await tester.enterText(find.byType(TextField), 'no such text');
    await tester.pumpAndSettle();
    expect(find.text('Nothing matches'), findsOneWidget);
  });
}
