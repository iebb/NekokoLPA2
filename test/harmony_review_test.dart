import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/l10n/app_localizations.dart';
import 'package:nlpa2/pages/harmony_omapi_help.dart';
import 'package:nlpa2/pages/harmony_privacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _app(Widget home, {String language = 'en'}) => MaterialApp(
  locale: Locale(language),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: home,
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('Back and decline leave the privacy gate closed', (tester) async {
    var declined = false;
    await tester.pumpWidget(
      _app(
        HarmonyPrivacyPrompt(
          onAccepted: () => fail('app started before accepting'),
          onDeclined: () => declined = true,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Read the privacy policy'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(HarmonyPrivacyPrompt), findsOneWidget);
    await tester.tap(find.text('Decline and exit'));
    await tester.pumpAndSettle();
    expect(declined, isTrue);
    expect(await HarmonyPrivacy.accepted(), isFalse);
    expect((await SharedPreferences.getInstance()).getKeys(), isEmpty);
  });

  for (final reports in [false, true]) {
    testWidgets(
      'Accept persists independently of optional reports ($reports)',
      (tester) async {
        var starts = 0;
        await tester.pumpWidget(
          _app(
            HarmonyPrivacyPrompt(
              onAccepted: () => starts++,
              onDeclined: () => fail('declined'),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(await HarmonyPrivacy.accepted(), isFalse);
        expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isFalse);
        if (reports) {
          await tester.ensureVisible(find.byType(Checkbox));
          await tester.tap(find.byType(Checkbox));
          await tester.pumpAndSettle();
        }
        expect(starts, 0);
        await tester.tap(find.text('Agree and continue'));
        await tester.pumpAndSettle();
        expect(starts, 1);
        expect(await HarmonyPrivacy.accepted(), isTrue);
        expect(
          (await SharedPreferences.getInstance()).getBool('enableNekokoStats'),
          reports,
        );
      },
    );
  }

  testWidgets('Chinese first launch fits compact phones with large text', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      _app(
        MediaQuery(
          data: const MediaQueryData(
            size: Size(360, 640),
            textScaler: TextScaler.linear(1.35),
          ),
          child: HarmonyPrivacyPrompt(onAccepted: () {}, onDeclined: () {}),
        ),
        language: 'zh',
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('隐私政策'), findsOneWidget);
    expect(find.text('阅读隐私政策'), findsOneWidget);
    expect(find.text('同意并继续').hitTestable(), findsOneWidget);
    expect(find.text('不同意并退出').hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final (language, heading, support) in [
    ('en', 'Troubleshooting', 'Contact support'),
    ('zh', '故障排除', '联系客服'),
  ]) {
    testWidgets('HarmonyOS shows OMAPI help without ARA-M rules ($language)', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(const HarmonyOmapiHelp(), language: language),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('HarmonyOS NEXT'), findsWidgets);
      expect(find.text('OMAPI'), findsOneWidget);
      expect(find.text(heading), findsOneWidget);
      for (final term in [
        'ARA-M',
        'Android',
        'Magisk',
        'SHA-1',
        'signatures',
        '签名',
      ]) {
        expect(find.textContaining(term), findsNothing);
      }
      await tester.scrollUntilVisible(
        find.text(support),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(find.text(support));
      await tester.pumpAndSettle();
      expect(find.text(supportAddress), findsOneWidget);
    });
  }
}
