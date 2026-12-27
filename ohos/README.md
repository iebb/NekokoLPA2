# NekokoLPA on HarmonyOS

NekokoLPA requires an ARM64 phone with HarmonyOS 5.0.5 (API 17) or later.
To use the SIM slot, insert a removable eSIM card that allows OMAPI access,
select the slot and tap **Refresh**. On a Huawei phone running HarmonyOS 7,
we verified that SIM 1 showed both installed profiles and the available space
after refresh and after returning to the app. This test left the profiles unchanged.

The [ArkTS plugin](entry/src/main/ets/omapi/OmapiPlugin.ets) shares the Android method
and event channels. [OmapiReader](entry/src/main/ets/omapi/OmapiReader.ets)
uses Connectivity Kit to open logical channels. The system selects the applet
and assigns the real channel number. The Flutter handle is local to the app.

## Build

Use the [OpenHarmony Flutter fork](https://gitcode.com/openharmony-sig/flutter_flutter)
at `3.44.9+ohos-1.0.0`, a HarmonyOS API 26 SDK, hvigorw, ohpm, Node.js,
Python 3 and PyYAML. Set `DEVECO_SDK_HOME` to the SDK directory containing
`default` and put the fork's `bin` and the build tools on PATH.

Run from the Flutter project root with the normal app assets in place.

```sh
flutter precache --ohos
python3 scripts/build_ohos.py
```

The script stages the app and HarmonyOS plugins in a temporary directory,
preserves the original pubspec and lockfile, and verifies the ARM64 release
at `build/ohos/entry-default-unsigned.hap`. The host targets phones and uses
the bundle ID `ee.nekoko.nlpa2`. The current port covers OMAPI and the
dependencies needed for startup. Bluetooth, USB CCID and VoWiFi are disabled
on this platform. Enter or paste an activation code to install a profile. Camera scanning,
image import and system notifications have no native port here.

## Verify

Run the reader tests on the host with Node.js 22.13 or newer and the Flutter
tests with the project's usual Flutter SDK.

```sh
node --test ohos/test/omapi.test.mjs
flutter test
```

For hardware testing, sign the release-mode HAP using a profile for the same
bundle ID and an authorized device. Huawei's [SE access guide](https://developer.huawei.com/consumer/en/doc/harmonyos-guides/nfc-se-access-guide/)
requires release mode. The SIM's access rules still determine whether the
app may select an AID and exchange APDUs.

The SDK signer can prompt for the keystore and key passwords. Point
`SIGN_DIR` at the directory containing the matching certificate chain,
keystore and profile, and set `KEY_ALIAS` to the alias in the keystore.

```sh
java -jar "$DEVECO_SDK_HOME/default/openharmony/toolchains/lib/hap-sign-tool.jar" \
  sign-app -mode localSign -signAlg SHA256withECDSA -compatibleVersion 17 \
  -keyAlias "$KEY_ALIAS" -pwdInputMode 1 -keystoreFile "$SIGN_DIR/$KEY_ALIAS.p12" \
  -appCertFile "$SIGN_DIR/$KEY_ALIAS.cer" -profileFile "$SIGN_DIR/$KEY_ALIAS.p7b" \
  -inFile build/ohos/entry-default-unsigned.hap -outFile build/ohos/entry-default-signed.hap
hdc install -r build/ohos/entry-default-signed.hap
hdc shell aa start -b ee.nekoko.nlpa2 -a EntryAbility
```

1. With a compatible test SIM inserted, open the reader list and verify the
   physical slot. HarmonyOS can return `SIM2` before `SIM`. These correspond
   to slot 2 and slot 1 respectively. Skip absent cards and `eSE`.
2. Select the reader and refresh the profile list. Confirm a denied applet
   surfaces as an access error. Never use a profile switch to test discovery.
3. Background and resume the app, then refresh. With a second test SIM, check
   that changes to the other slot do not interrupt the current session.

Huawei's [OMAPI reference](https://developer.huawei.com/consumer/en/doc/harmonyos-references/js-apis-secureelement/)
lists SIM2 support from API 22. The bridge tries the supplied AIDs in order.
A missing applet (3300102) or an AID-specific denial (3300103) can leave
other candidates available. If none succeeds, an access denial takes
precedence over a missing applet. An I/O failure stops the scan. Only a
channel known to be missing before the first APDU permits automatic reopening.
If the channel is lost during a chained command or GET RESPONSE, the app
reports the error without replaying the command.
