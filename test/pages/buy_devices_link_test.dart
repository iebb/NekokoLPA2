import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/config.dart';
import 'package:nlpa2/l10n/app_localizations.dart';
import 'package:nlpa2/pages/settings_page.dart';
import 'package:nlpa2/widgets/profiles_screen/state_messages.dart';
import 'package:url_launcher_platform_interface/link.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

class _Launcher extends UrlLauncherPlatform {
  final launched = <(String, PreferredLaunchMode)>[];

  @override
  LinkDelegate? get linkDelegate => null;

  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    launched.add((url, options.mode));
    return true;
  }
}

/// Run with --dart-define=LITE_BUILD=true to check NekokoLPA, and with
/// ESIM9_BUILD=true to check that 9eSIM has no such link.
void main() {
  const shown = kIsLite && !bool.fromEnvironment('ESIM9_BUILD');

  Future<void> check(WidgetTester tester, Widget page) async {
    await tester.binding.setSurfaceSize(const Size(1200, 4000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final launcher = _Launcher();
    UrlLauncherPlatform.instance = launcher;

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: page,
      ),
    );
    await tester.pumpAndSettle();

    final link = find.text('Buy compatible devices');
    expect(link, shown ? findsOneWidget : findsNothing);
    if (!shown) return;
    await tester.tap(link);
    await tester.pumpAndSettle();
    expect(launcher.launched, [
      ('https://n.lpa.ee/products', PreferredLaunchMode.externalApplication),
    ]);
  }

  testWidgets('settings', (tester) => check(tester, const SettingsPage()));

  testWidgets(
    'no-reader screen',
    (tester) => check(
      tester,
      Scaffold(
        body: NoReadersState(
          isLoading: false,
          onConnectRemote: () {},
          onReaderSelected: (_) {},
          onReadersLoaded: () async {},
        ),
      ),
    ),
  );
}
