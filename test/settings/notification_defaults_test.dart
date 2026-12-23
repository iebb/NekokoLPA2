import 'package:flutter_test/flutter_test.dart';
import 'package:nlpa2/config.dart';
import 'package:nlpa2/settings/app_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Run with --dart-define=ESIM9_BUILD=true to check the 9eSIM defaults.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('9eSIM reports only downloads and removals by default', () async {
    SharedPreferences.setMockInitialValues({});
    final settings = AppSettings();
    await settings.init();

    expect(settings.notifAutoSendInstall, isTrue);
    expect(settings.notifAutoSendDelete, isTrue);
    expect(settings.notifProcessBeforeDownload, isTrue);
    expect(settings.notifProcessAfterInstall, isTrue);
    expect(settings.notifProcessAfterDeletion, isTrue);

    expect(settings.notifAutoSendEnable, !kIsEsim9);
    expect(settings.notifAutoSendDisable, !kIsEsim9);
    expect(settings.notifProcessInitialLoad, !kIsEsim9);
    expect(settings.notifProcessAfterSwitch, !kIsEsim9);
    expect(settings.notifHalAfterSwitch, !kIsEsim9);
    expect(settings.notifHalSendEnable, !kIsEsim9);
    expect(settings.notifHalSendDisable, !kIsEsim9);
  });

  test('a choice the user made survives the defaults', () async {
    SharedPreferences.setMockInitialValues({
      'notifAutoSendEnable': true,
      'notifAutoSendDisable': true,
      'notifProcessInitialLoad': true,
      'notifProcessAfterSwitch': true,
    });
    final settings = AppSettings();
    await settings.init();

    expect(settings.notifAutoSendEnable, isTrue);
    expect(settings.notifAutoSendDisable, isTrue);
    expect(settings.notifProcessInitialLoad, isTrue);
    expect(settings.notifProcessAfterSwitch, isTrue);
    expect(settings.notifHalAfterSwitch, isTrue);
  });
}
