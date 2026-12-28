import 'utils/platform_adapter.dart';

bool get kIsPrivileged =>
    const bool.fromEnvironment('PRIVILEGED_BUILD', defaultValue: false) &&
    PlatformX.isAndroid;

bool get kIsEsim9 =>
    const bool.fromEnvironment('ESIM9_BUILD', defaultValue: false);

/// The lite edition: NekokoLPA and 9eSIM. It leaves out Wi-Fi calling and
/// eSIM transfers. A compile-time constant, so their code is dropped from the
/// binary; scripts/prepare_flavor.py drops the native Wi-Fi calling engine.
const bool kIsLite =
    bool.fromEnvironment('LITE_BUILD') || bool.fromEnvironment('ESIM9_BUILD');

/// HarmonyOS shows SIM compatibility guidance locally. The web catalog
/// includes prices and purchase links for external hardware.
bool get showDeviceCatalog => !PlatformX.isOhos && kBuyDevicesUrl.isNotEmpty;

/// Where NekokoLPA sends people who still need an eSIM card or a reader. It has
/// no browser tabs, unlike 9eSIM and NLPA Pro, so this opens the system browser.
const String kBuyDevicesUrl = kIsLite && !bool.fromEnvironment('ESIM9_BUILD')
    ? 'https://n.lpa.ee/products'
    : '';

/// Sentry is part of the 9eSIM build only. Both are compile-time constants, so
/// every other build drops the reporting code and ignores a DSN it is given.
const String kSentryDsn = bool.fromEnvironment('ESIM9_BUILD')
    ? String.fromEnvironment('SENTRY_DSN')
    : '';
const bool kSentryEnabled = kSentryDsn != '';

class AppConfig {
  static const String appName = kIsLite ? 'NekokoLPA' : 'NLPA Pro';
}
