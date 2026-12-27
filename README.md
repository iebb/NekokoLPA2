![NLPA Pro — cross-platform eSIM manager](docs/assets/readme-banner.png)

# NLPA Pro

[![GitHub downloads](https://img.shields.io/github/downloads/iebb/NekokoLPA2/total?logo=github&label=downloads&color=2563eb)](https://github.com/iebb/NekokoLPA2/releases)
[![MIT license](https://img.shields.io/badge/license-MIT-16845b)](LICENSE)
[![Translate on Crowdin](https://badges.crowdin.net/nekokolpa2/localized.svg)](https://crowdin.com/project/nekokolpa2)
[![Sponsor @iebb on GitHub](https://img.shields.io/badge/Sponsor-@iebb-db2777?logo=githubsponsors&logoColor=white)](https://github.com/sponsors/iebb)

[日本語](README_ja-JP.md) · [简体中文](README_zh-CN.md)

Manage eSIM profiles on a compatible eSIM card (eUICC) with a USB, Bluetooth,
or remote reader. On supported Android devices, you can also use the phone’s SIM slots
or built-in eSIM. On [HarmonyOS](ohos/README.md), **NekokoLPA** supports
removable eSIM cards in compatible SIM slots through OMAPI.

[![App Store](https://img.shields.io/badge/App_Store-0D76DB?style=for-the-badge&logo=appstore&logoColor=white)](https://apps.apple.com/en/app/nekokolpa-2/id6757540723)
[![Google Play](https://img.shields.io/badge/Google_Play-137A45?style=for-the-badge&logo=googleplay&logoColor=white)](https://play.google.com/store/apps/details?id=ee.nekoko.nlpa)
[![Latest GitHub release](https://img.shields.io/github/v/release/iebb/NekokoLPA2?style=for-the-badge&logo=github&label=Release&color=24292f)](https://github.com/iebb/NekokoLPA2/releases/latest)
[![TestFlight](https://img.shields.io/badge/TestFlight-2463AB?style=for-the-badge&logo=apple&logoColor=white)](https://testflight.apple.com/join/bP38fzC4)
[![Open the web app](https://img.shields.io/badge/Web_App-5B42BB?style=for-the-badge&logo=googlechrome&logoColor=white)](https://web.lpa.ee)

## What you can do

- **Install profiles** by scanning a QR code, importing a QR image, or pasting an activation code. Use **Batch Download** for multiple profiles.
- **Switch profiles** by enabling or disabling them. Rename or delete profiles on the card. Transfer an eSIM when your carrier and reader support it.
- **Organize profiles** with icons, notes, and tags. Set reminders for expiry dates and renewals.
- **Check plan details** such as your 3HK line expiry, eSIM.gg balance, or eSIM.cc rewards.
- **Identify a physical SIM** by reading its operator and card details on a compatible reader.

## Connect a reader

| Platform | Supported connections |
| --- | --- |
| Android | USB CCID, Bluetooth LE, remote readers, and compatible SIM slots |
| [HarmonyOS](ohos/README.md) | SIM slots through OMAPI (experimental) and remote readers |
| iOS and macOS | USB CCID, Bluetooth LE, and remote readers |
| Windows | USB CCID, Bluetooth LE, [Phoenix/Smartmouse serial readers](docs/phoenix-card-reader.md), and remote readers |
| Linux | USB CCID and remote readers |
| Chromium browsers | Web Bluetooth, WebUSB (SCRP and WebCard), and remote readers |

On **iOS**, the app manages the card in the connected reader. It cannot access
the iPhone’s built-in eSIM. On **Android**, access depends on the device and
the card’s permissions. Options include OMAPI, the [ADB bridge](docs/android-adb-bridge.txt),
and Shizuku (SE HAL or Qualcomm QRTR). On rooted devices, [OTBridge or the
privileged app](docs/android-root.md) can provide Telephony API access.

1. In **Settings → Reader Types**, enable your connection type if needed.
2. Plug in your reader, scan for a Bluetooth device, or configure a remote reader. Grant any requested device permissions.
3. Select the reader or SIM slot to see its profiles. To install a new one, choose **Download Profile** and scan the carrier’s QR code or enter the activation code.

### HarmonyOS

Insert a removable eSIM card, open **NekokoLPA** and select its SIM slot.
Tap **Refresh** to see installed profiles and free space. The phone must
support OMAPI and the card must allow access by the app. To add a profile,
enter or paste your carrier’s activation code. This build does not support
QR scanning or external USB and Bluetooth readers.

### Supported Bluetooth readers

Match your reader or Bluetooth eSIM card to the name shown in the scan.
The letters and numbers at the end vary by device.

| Brand and model | Bluetooth name examples |
| --- | --- |
| 9eSIM / SimLink (legacy) | `eSIM_Writer` |
| 9eSIM | `9eSIM12AB34` (six hexadecimal digits) |
| 9eSIM B0 Plus | `9eSIM12345678` (eight decimal digits) |
| BeeSIM | `BeeSIM`, `BeeSIM-Reader` |
| ESTKme RED | `ESTKme-RED` (first generation), `ESTKme RED` (second generation) |
| FOESIM / 7eSIM (v2.9.0+) | `eSIM-BLE-12345678`, `eSIM-BLER-12345678` |
| GlocalMe | `GlocalMe` |
| Linklan / Linksfield (v2.7.0+) | `BLE-eSIM-12345678` |
| Tianyu (TYBLE) | `SCT-BT-12345678`, `TES-BT-12345678` |
| Xesim X7 (v2.8.0+) | `Xesim123456` (six hexadecimal digits) |

Compatibility depends on the model and firmware. For GlocalMe, use the
native app for Bluetooth discovery.

### Experimental Wi-Fi calling and SMS

These features require an external reader and a carrier that supports Wi-Fi
calling for your subscription.

- **iOS** — Open **Manage** to use Wi-Fi calling with a USB CCID or supported RED Bluetooth reader. A [SIP bridge](docs/sip-bridge.md) can link the line to your own SIP server.
- **Windows, macOS, and Linux** — Enable **VoWiFi** in **Settings**, then choose **Load current SIM to VoWiFi** on the reader page. Send and receive SMS in the **VoWiFi** tab. The reader must support raw APDUs on the basic channel.

### Developer tools

**Developer Mode** in **Settings** adds an APDU console, a card report, a trace of
the messages exchanged with the card and SM-DP+, and a TLV decoder. See
[Developer tools](docs/developer-tools.md).

How a profile is checked and installed: [Adding a profile](docs/profile-download.md).

## Run and build from source

Use Flutter **3.47.2**, the version pinned in [CI](.github/workflows/build.yml).
Clone the repository and install the dependencies.

```sh
git clone --branch master https://github.com/iebb/NekokoLPA2.git
cd NekokoLPA2
flutter pub get
flutter devices
```

Run the commands below from the repository root. For Android and iOS, replace
`DEVICE_ID` with the ID shown by `flutter devices`.

### Web and desktop

Use Chrome for local web development. Build each desktop app on its target OS.

| Target | Prerequisites | Run | Release build |
| --- | --- | --- | --- |
| Web | Flutter web support | `flutter run -d chrome` | `flutter build web --release` |
| macOS | Xcode and CocoaPods | `flutter run -d macos` | `flutter build macos --release` |
| Windows | Visual Studio with the **Desktop development with C++** workload | `flutter run -d windows` | `flutter build windows --release` |
| Linux | Flutter’s Linux toolchain and the [system libraries used in CI](.github/workflows/build.yml) | `flutter run -d linux` | `flutter build linux --release` |

### Android Community

Install JDK 17, the Android SDK and NDK, Rust 1.89 or later, and Go 1.26.3 or later.
Gradle builds the Rust and Go parts.

```sh
# Run on a device
flutter run -d DEVICE_ID --flavor community --dart-define=APP_VARIANT=community

# Build a release APK
flutter build apk --release --flavor community --dart-define=APP_VARIANT=community
```

For a reproducible APK, follow the [Community build guide](docs/reproducible-community.md).

### iOS

On macOS, install Xcode, CocoaPods, and the [Go toolchain and binding tools](docs/ios-vowifi.txt).
To run on an iPhone, configure signing in Xcode and build the native libraries first.

```sh
bash scripts/build_ios_vowifi.sh --framework-only
flutter run -d DEVICE_ID
```

For an unsigned release, build the libraries and app together.

```sh
bash scripts/build_ios_vowifi.sh --app
```

### Optional key lookup for GM cards

Add `--dart-define=GM_PSK_URL=YOUR_SERVICE_URL` to a Flutter run or build
command to enable key lookup for GM cards. Without it, the app uses cached keys only.
