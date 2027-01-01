# Changelog

All notable changes to NekokoLPA2 will be documented in this file.

## [Unreleased]

### Added
- On Android 13 and later, the profile menu of an enabled profile now has **Carrier phone number**. It sets or clears the number Android shows for that line in SIM settings, using `SubscriptionManager.setCarrierPhoneNumber`. The value is stored in Android only; the profile, EF-MSISDN and IMS registration are not changed. Android only accepts this from an app with carrier privileges for the subscription, which NekokoLPA has on a removable eUICC (#82).

## [3.0.3+620] - 2026-12-31

### Added
- **NLPA Pro** adds a software eUICC for SGP.26 testing under **Settings → Connectivity → vEUICC**. Import a test identity, download and manage test profiles, and export or restore the card as a ZIP. Use test credentials only. The signing key and applet data are stored unencrypted on disk and in exports.
- Plugins can provide configured readers and settings pages. The reader list refreshes when a plugin adds or removes a reader.

## [3.0.2+619] - 2026-12-31

### Fixed
- Downloads keep the authenticated card channel open from preview through installation. This fixes a “noSession (4)” error on cards that lose authentication when the app selects the card application again or reads notifications.
- If a preview expires, the app can authenticate once more before fetching the profile. It verifies the card, profile and accepted restrictions before continuing.
- Batch downloads and eSIM transfers keep notification reads outside the authenticated exchange. Opening a preview alone does not send pending notifications.

## [3.0.1+618] - 2026-12-31

### Fixed
- You can reopen a paused notification queue, leave the scanner and use profile controls while notifications run. Manual sends show progress on their own row.
- Downloads, batch installs and transfers continue while notification servers respond. A stalled server now leaves its remaining notifications queued for the next pass.
- Background cleanup yields to a new foreground card session or profile switch.

## [3.0.1+617] - 2026-12-31

### Added
- Open Profile Details to see downloads saved on this device for the same ICCID. Select a download to reveal its matching ID and confirmation code, if used. Resetting the database clears the saved codes.

### Fixed
- Enter a confirmation code once when scanning a QR code. The preview keeps it editable and clears it when you switch to a different activation code.
- A reused notification number no longer inherits an earlier delivery or removal. Cleanup checks the signed entry after reconnecting to the card.
- History retries share active sends, preserve successful receipts and show the actual server response. Pausing no longer blocks a download on an open card channel.
- Batch downloads keep earlier results when refreshing the remaining card space.

### Performance
- After a single install, notifications are backed up on the device and sent in the background. Requests to the same server reuse a connection. Card cleanup verifies removals in groups.
- Profile refreshes batch database reads and writes. Fast readers update progress less often, and optional size reporting no longer waits for a full download timeout.

## [3.0.0+616] - 2026-12-28

### HarmonyOS
- Review the privacy policy before connecting to a card. Installation reports are optional and off until you enable them.
- Find SIM slot setup, HarmonyOS NEXT access rules and customer support in the app, even without a card.

## [3.0.0+615] - 2026-12-27

### Added
- Android: Wi-Fi calling, with calls, SMS and the SIP bridge, using the SIM in a reader. Keep the app open: Android turns the microphone off in the background.
- Wi-Fi calling works with every reader that opens the SIM's basic channel, not only USB and RED readers. OMAPI does not.

### Changed
- NekokoLPA 2 is now called NLPA Pro. On Android, Windows and Linux it is the same app: updates install over it and keep your data. On iPhone, iPad and Mac, NLPA Pro is a separate app and does not update NekokoLPA 2.
- 9eSIM no longer includes Wi-Fi calling or eSIM transfers. It keeps its browser tabs.
- 9eSIM sends notifications automatically only for downloads and removals by default, no longer on launch or when an eSIM is switched, enabled or disabled. Settings you have changed stay as they are.
- Android 12 and later: the app no longer asks for location. Finding Bluetooth readers needs it only on Android 11 and older.
- An eSIM whose provider sets limits is no longer stopped before installing when the card's rules don't list them. The app still asks first, and the card decides during installation.

### Fixed
- The web app builds again, and Community Android builds are attached to every release so their update notices stay current.
- 7eSIM Bluetooth readers: when the reader doesn't accept the usual handshake, the app tries the ones in the 7eSIM protocol document.

## [2.10.0+613] - 2026-12-22

### Added
- iOS: a SIP bridge links Wi-Fi calling to your own SIP server, so a softphone or PBX can make and receive the SIM's calls. Calling out is off until you allow it. See docs/sip-bridge.md.
- Developer Mode: APDU console, card report, protocol trace of the messages exchanged with the card and SM-DP+, and a TLV decoder.
- Limits set by a provider: when an eSIM can't be turned off or deleted once installed, the app says so and asks before installing it. If the card doesn't allow the provider to set those limits, the download stops.
- An eSIM can be looked up on the SM-DP+ server stored on the card, without an activation code.

### Changed
- Adding an eSIM starts with scanning a QR code, choosing a picture or pasting the code; typing the server details by hand is folded away. Pasting also finds a code inside a message or setup link.
- Plainer wording throughout, and download errors that say what to do next, with the original text under Technical details.
- All nine translations are complete, including the VoWiFi screens and the desktop VoWiFi page, which was English only.
- The stock theme uses the system font instead of downloading one.

### Fixed
- Notifications: the card is free while they are sent, so a slow server no longer holds up switching profiles or starting a download. A notification is sent only once when several sends overlap.

### Security
- When an activation code names the server's identity (SM-DP+ OID), the server's certificate must match it, or nothing is downloaded.

## [2.9.0+612] - 2026-12-19

### Added
- FOESIM/7eSIM eSIM-BLE Bluetooth readers (#72).

### Changed
- Profile preview: Download is the main button, with separate Cancel and Later buttons below it (#73). Cancel turns the download down; Later asks the carrier to keep the activation code for another try, which not every carrier honours.
- eUICC information: values line up, and tapping one copies it.
- eSIM transfer over OMAPI asks before enabling the source profile, since on some cards a profile's access rules block the app once it is enabled. If the switch fails, it explains how to switch back with SIM Toolkit (#71).
- QRTR reader: when the firmware's SELinux policy refuses Shizuku started over ADB a QRTR socket, the QRTR setting says so instead of the reader silently going missing (#70).

### Fixed
- SE HAL: enabling or disabling a profile with a 19-digit ICCID, including the source profile of an eSIM transfer, no longer fails with "Invalid ICCID" (#71).
- VoWiFi: send the device identity (IMEI) in the format 3GPP TS 24.302 specifies, and again when the ePDG asks for it. ePDGs that read it, such as One NZ's, rejected the connection with INVALID_SYNTAX (#69).

## [2.8.2+611] - 2026-11-29

### Fixed
- Store builds can fetch authentication keys for supported eSIM cards.

## [2.8.1+610] - 2026-11-29

### Fixed
- Xesim X7: a card renamed with letters A–F in its six-character suffix is still recognised as an Xesim card, so it can connect and be renamed back (#68).
- Xesim X7: right after a rename, connect with the name the card now advertises instead of the old one, which made authentication fail even with the correct password (#68).

## [2.8.0+609] - 2026-11-29

### Added
- Xesim X7 Bluetooth eSIM cards (#66), driven like 9eSIM cards, including rename and password change. The card's six-digit Bluetooth password is issued by Xesim and is not printed on the card.
- Hide everything: the eye button now cycles through showing all, masking as configured, and hiding the EID, ICCID, phone number and balance completely (#65).

### Changed
- Redaction settings: turning a segment on now masks it, and existing choices are converted on first launch. By default the ICCID shows its first 8 digits and the EID its first 8 and last 2 (#65).
- The profile card masks the last 6 digits of the phone number and the whole balance while the eye is set to mask (#65).

## [2.7.0+608] - 2026-11-24

### Added
- Linklan/Linksfield BLE-eSIM Bluetooth readers (#64). The card's six-digit password defaults to the last six digits of its EID; it is asked for on first use, and asked for again on the next connect if the card turns it down.

### Fixed
- OMAPI: when the system refuses the eUICC's application, show "Access denied" with the system's reason, and stop resetting the session and retrying an open that cannot succeed. Pixels on Android 17 with the November 2026 update refuse it with "Restricted AID is not allowed in UICC terminal" (#61), which previously showed as "Card Unsupported"; the restriction itself is in Android and cannot be lifted by the app.
- OMAPI: the message shown when a profile switch's outcome could not be read back can now be translated.
- OMAPI: when the SIM reloads during a profile switch and the reply is lost, read the profile state back on fresh channels instead of requiring a device restart (#60). The restart lock stays when the slot does not reload or an old channel is still open.
- QRTR reader: give the card up to 30 seconds to answer an APDU instead of 2. A command the eUICC took longer over, such as a signature or a block of a profile, was reported as "qrtr did not answer", which could break a download partway and use up the profile.

## [2.6.0+607] - 2026-11-21

### Added
- Windows: Phoenix/Smartmouse USB-to-serial SIM readers (PL2303, CH340 and the common transparent-shell USB SIM reader), turned on under Settings → Reader types.
- Foldable and landscape layouts: a labelled navigation rail on touch screens of medium width and up, and the profiles header, profile list and settings split around the fold of a folding screen, including the iPhone Duo on iOS 27.1 and later. Headers keep clear of a landscape phone's side insets.

### Changed
- Sentry, and with it the "Send report" button, is part of the 9eSIM build only. Every other build ignores a Sentry DSN and sends nothing.
- The BeeSIM "Update BeeSIM firmware" reader action is turned off while the BeeSIM firmware server presents an expired TLS certificate.
- Startup no longer asks the OTBridge helper for its slot list once the OMAPI and TMAPI reader choices are stored, and waits at most 5 seconds for it otherwise.
- Readers that cannot be connected to are no longer listed: an empty removable Telephony (TMAPI) slot, and the QRTR modem when it does not answer. An eUICC with no enabled profile stays listed, and QRTR still shows one reader before the Shizuku permission is granted, since connecting to it is what asks for the permission.
- The OMAPI "Keep this eUICC available" notice appears only after a profile is disabled in the app, no longer on every connection or profile switch.

### Security
- Accept unverified TLS certificates only on SM-DP+ and SM-DS requests, where the eUICC authenticates the server. Making one such request previously turned certificate checks off for the rest of the app until it was closed, including the update check and reader firmware downloads.
- Desktop VoWiFi authenticates the ePDG before it tunnels anything. The tunnel checks the AT_MAC on the EAP-AKA challenge and the AUTH the ePDG sends with the tunnel, and fails the attach if either is wrong or missing. Previously a server that relayed the EAP-AKA exchange to the real ePDG could take over the tunnel.
- Desktop VoWiFi no longer writes the SIM's IMSI, ICCID or AKA authentication vectors (RAND, AUTN, RES, CK, IK) to its logs.

### Fixed
- Profile download no longer reuses a session channel that has already been closed.
- Retry enabling a profile without REFRESH when the card rejects REFRESH with a vendor error.
- Desktop VoWiFi: release the socket of every ePDG address that fails to attach, close the tunnel when registration fails, and ignore malformed IKE and UDP packets that could previously hang or stop the tunnel.
- Desktop VoWiFi: show an error when sending an SMS, refreshing or disconnecting fails, instead of failing silently.
- eSIM transfer: stop waiting when a carrier entitlement server accepts a request and never answers.
- Batch download: run over the list just entered. The first row's status and ICCID could previously be written to a list that had already been replaced.
- Tag reminders: a failed load no longer leaves the loading spinner up for good.
- Show a 3HK number as soon as it has been looked up, instead of only after the next profile reload.
- Run each provider plugin's profile lookup independently, so a slow or failing one no longer delays or cancels the others.
- Give the update check, operator icon downloads and installation statistics a timeout, so an unresponsive server cannot leave them waiting forever.
- Unregister the Android SIM state receiver when the app's engine is torn down; it was previously left registered each time the activity was recreated.

## [2.5.0+606] - 2026-11-10

### Added
- A "Send report" button on the "SIM/eSIM channel became invalid" error screen. After confirming, it sends the error, device model and recent app log to Sentry for review. Nothing is sent unless the button is pressed.

### Fixed
- Clear the OMAPI "SIM/eSIM channel became invalid" lock after a device restart even when the saved failure has no message or no boot identity. Such a lock previously survived every restart, so OMAPI stayed unusable until the app's data was cleared.

## [2.4.5+605] - 2026-11-08

### Fixed
- Send STORE DATA in 120-byte blocks by default, as lpac does, fixing profile downloads that stalled over OMAPI on modems that reject larger blocks. The APDU segment size setting now ranges from 60 to 240.

## [2.4.4+604] - 2026-11-01

### Fixed
- Allow bound UDP sockets in sandboxed macOS release builds, fixing VoWiFi ePDG attachment failing with "Operation not permitted".

## [2.4.3+603] - 2026-10-31

### Fixed
- Restore standard iOS Bluetooth discovery so BeeSIM and other name-discovered readers are not excluded by AccessorySetupKit service filters.
- Keep Bluetooth reader setup errors inside the dialog error handler.
- Keep delivered notifications visible while they remain on the eUICC, and verify card removal before reporting success (#42).
- Preserve a minimal delivery receipt when local history is deleted, preventing an already delivered notification from being sent again (#42).
- Queue automatic notification processing after profile operations instead of losing requests during a concurrent badge refresh (#43).
- Send notifications without requiring an unrelated connectivity-probe server to be reachable (#43).

### Build and distribution
- Build Community and rooted Community Android APKs from public source without private credentials, verifying identical signed APKs across two clean builds.
- Publish shared build and release tooling in NekokoLPA2; keep brand data and distribution credentials separate.

## [2.4.2+602] - 2026-10-31

### Fixed
- Keep iOS AccessorySetupKit registration out of the shared macOS Bluetooth implementation.
- Close released cached OMAPI channels immediately when Android enters the background, addressing the restart safety-marker path reported in #58. Keep active operations and reboot protection after a real channel-close failure.
- Retry WebCard AID selection on the basic channel when a driver allocates a logical channel but SELECT returns 6881 (#31).

### Added
- Recognize the optional ATR eUICC capability flag and show OMAPI users a notice about keeping the SIM/eSIM slot enabled in Android system settings.
- Published the 3HK number, line-expiry and package-status plugin. All provider plugins now live in the public repository.
- Added iOS accessory setup for supported Bluetooth readers.

### Changed
- Name the public Android variant Community, retaining the existing package ID and signing certificate for upgrades. Desktop and web builds use NekokoLPA 2.
- Publish the shared Windows/Linux builds to standard desktop update feeds, retaining earlier channel and filename compatibility.
- Move Crowdin synchronization, validation and translation documentation into NekokoLPA2.

### Upgrade notes
- An existing reboot-required OMAPI marker still needs one device restart after updating; clearing app data is unnecessary.
- Xiaomi and WebCard fixes have automated regression coverage; confirmation on the affected hardware is pending. See [issue review](docs/issue-audit-602.md).

## [2.4.1+601] - 2026-10-29

### Performance
- Initialize tabs on first visit and pause inactive Flutter animations while retaining page state.
- Isolate settings-row repaint work, cache profile-size/icon misses, and index/cache size predictions with reference parsing outside the mobile UI isolate.

### Added
- Published eSIM.cc rewards/portal integration and eSIM.gg number, balance and package status integration.

### Fixed
- Clear the OMAPI crash guard only at a verified channel-free idle checkpoint, preventing normal app restarts from hiding built-in readers. Actual failed channel cleanup remains reboot-required.
- Wait for asynchronous OMAPI service connection, refresh discovery when it connects, honor forced reader refresh and show reboot-required discovery errors instead of an empty-reader prompt.
- Keep built-in reader defaults available if an installed OTBridge provider fails discovery.

### Upgrade notes
- If 2.4.0 already left OMAPI blocked with a reboot-required safety marker, install this update and restart the device once. Clearing app data is not required.
- Scrolling work has been reduced and regression-tested; physical-device frame timing has not yet been measured.

## [2.4.0+600] - 2026-10-28

### Added
- Published TYBLE reader support.
- Published experimental desktop VoWiFi/SMS for Windows, macOS and Linux, with explicit opt-in and the existing 9eSIM-build restriction.
- Published plain-SIM identity and operator probing for readers that support raw APDUs.
- Added eSTK.me slot selection, Android SE HAL readers and profile database import/export.
- Moved OTBridge source and APK/Magisk/KernelSU module builds into NekokoLPA2.
- Retained full rooted Android APK/module builds alongside normal and helper-based installations.

### Fixed
- Fixed 9eSIM B0 Plus detection for eight-digit advertised names and authentication using the advertised device UID.
- Enforced the Android and OMAPI VoWiFi restrictions at reader and service entry points.
- Improved desktop IMS authentication with quoted Digest challenges, MCC-independent qop negotiation, AUTS resynchronization, binary RES handling and nonce counts.
- Matched SIP final responses to their transactions, retained registration service routes, honored Min-Expires and serialized overlapping socket writes.

### Documentation
- Added a README banner, getting-started and build instructions, VoWiFi restrictions, troubleshooting and an IMS research/verification guide.

## [2.2.5+587] - 2026-09-24

### Changed
- The macOS app requires macOS 12 or later.

### Fixed
- eUICC signing requests from websites accept a non-standard IMEI or TAC given as integers, instead of failing with "IMEI integer must contain exactly 15 decimal digits".
- When a profile fails to install, the reason (such as insufficient memory) is shown even on cards holding many install notifications, instead of an APDU error over Bluetooth readers.

## [2.2.4+586] - 2026-08-29

### Fixed
- Confirmation codes are hashed over the transaction identifier itself rather than its text form, so a server that issues a short identifier no longer rejects a correct code.
- Carrier eSIM transfers send the device IMEI in the right digit order; carriers that validate it no longer refuse the transfer.
- USB card readers release their connection when disconnected, instead of leaking one per session until connecting stopped working.
- Profile downloads give up on an unresponsive server instead of waiting indefinitely, and the screen now explains why it cannot be dismissed mid-operation.
- Rejecting a previewed profile ends the session with the server, so the next attempt is not refused as already in progress.
- Reader actions such as loading the current SIM to VoWiFi act on the profiles currently on the card rather than a stale list.

## [2.2.1+583] - 2026-08-11

### Fixed
- Fixed eUICC signing when a valid 15-digit IMEI is supplied as unsigned integer bytes.

## [2.1.5+575] - 2026-07-10

### Added
- Added Russian localization from Crowdin.

## [2.1.4+574] - 2026-07-10

### Fixed
- Show and edit the device TAC instead of the internal 16-digit stored IMEI encoding.
- Use TAC `35383741` by default while still accepting a full 15-digit IMEI.

## [2.1.0+569] - 2026-06-01

### Changed
- Prepared public store branding and standard platform icons.
- Restricted GitHub release publishing to the release branch.

## [2.0.10+568] - 2026-05-24

### Added
- Added distinct OMAPI and Telephony API reader icons.
- Added notification send, delete, and completion animations with a session-only pause control.

### Changed
- Improved eSIM switching stability across OMAPI and Telephony API readers.
- Notification processing now follows auto-trigger settings unless paused by the user.

### Fixed
- Fixed launch-time eSIM switching failures and reader deduplication for channels pointing at the same card.
- Fixed notification count taps showing stale sent notifications before fresh metadata finishes loading.

## [2.0.8+564] - 2026-04-03

### Added
- Android now detects rooted devices and shows that OTBridge can be used to enable Telephony support and bypass OMAPI ARA-M restrictions.

### Changed
- Android prefers the external OTBridge provider path when present.
- Android CI no longer builds the privileged NekokoLPA2 variant.

## [2.0.4+555] - 2026-02-15

### Added
- Improved eSTK.me Card support

## [2.0.2+543] - 2026-01-25

RemoCard v2.0 and minor UI fixes

## [2.0.2+542] - 2026-01-25

Added a browser with signing capabilities.

## [2.0.2+541] - 2026-01-25

Profile Size Predictions, Optimized Reset Flag

## [2.0.2+540] - 2026-01-24

### Added
- **IMEI**: Added IMEI to settings.

### Fixed
- **Wrong IMEI generation**: Fixed wrong IMEI generation. Previously it might contain non-numeric characters.

## [2.0.2+538] - 2026-01-22

### Changed
- **Version**: Bumped version to 2.0.2+538 to make Apple Happy.

### Fixed
- **TMAPI Handling**: Now it should work on Android 13- devices.
- **Remote Card Handling**: Now it should work again.

### Added
- **Download Size Prediction**: Allow predicting download size before downloading.

## [2.0.1+537] - 2026-01-22

### Changed
- **Version**: Bumped version to 2.0.1+537 to allow upgrading

### Added
- **Size Data Migration**: Now it's possible to read from v1 App's size stats and migrate them to v2 App with same package name.

## [2.0.1+35] - 2026-01-22

### Added
- **EUICC Signatures**: Added EUICC Signatures support.
- **Connection Stability**: Improved how the app manages smart card connections to prevent "channel busy" errors and ensure smoother profile loading.

## [2.0.1+34] - 2026-01-21

### Added
- **Deep Link Direct Download**: Added Deep Link Direct Download support. Now you can use urls to download profiles directly from the app, including webviews.

## [2.0.1+33] - 2026-01-20

### Added
- **Deep Linking Support**: Added Deep Linking support. Now you can use urls such as https://install.lpa.ee/LPA:1$smdp.example$MATCHING-ID to open the app.


## [2.0.0+32] - 2026-01-20

### Added
- **Linux Support**: Added Linux support.

## [2.0.0+31] - 2026-01-19

### Improved
- **Connection Stability**: Improved how the app manages smart card connections to prevent "channel busy" errors and ensure smoother profile loading.
- **Better User Feedback**: Fixed a bug where the app showed "Not Connected" while still trying to connect to a reader.
- **Connection Recovery**: Added easy "Cancel" and "Retry" buttons if a connection to a card reader takes too long.


## [2.0.0+30] - 2026-01-18

### Added
- **Variant-Specific Branding**: Added dynamic logos for app variants.
- **Improved Variant Detection**: Support for variants via package name and build environment.

### Fixed
- **Rooted Device Support**: Robustified Telephony/TMAPI plugin to prevent crashes on high-privileged builds on some devices.

## [2.0.0+29] - 2026-01-17

### Fixed
- **Multi-Language Support**: Improved translations.
- **Bluetooth Connection**: Improved Bluetooth connection handling.

## [2.0.0+28] - 2026-01-15

### Added
- **Multi-Language Support**: Added support for Spanish, French, Japanese, and Chinese.
- **Bluetooth-on-Windows Support**: Added support for Bluetooth on Windows.

## [2.0.0+27] - 2026-01-14

### Added
- **Phone Number Parsing**: Customizable E.164 / National Number Parsing

### Fixed
- **Card Switch Handling**: Better support for Android on OMAPI

## [2.0.0+26] - 2026-01-14

### Added
- **Custom Profile Icons**: Set custom icons for profiles from gallery, remote Nekoko icons, or eSIM card icons
- **Copy ICCID**: Quick copy profile ICCID to clipboard from context menu
- **Enhanced Tag Notifications**: Tag-based notification scheduling system

### Changed
- **Compact UI**: Improved space efficiency on small screens with scrollable dialogs and menus

### Fixed
- **Permission Handling**: Better support for Linux/macOS with clear unsupported platform messages
