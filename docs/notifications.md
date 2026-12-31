# eUICC notifications

Profile installation, enabling, disabling and deletion can create signed notifications for the operator’s SM-DP+ server. Automatic sending and automatic card removal are separate settings for each operation.

Every app sends all four kinds by default, on launch and after each operation. 9eSIM is the exception: by default it sends only installation and deletion notifications, around downloads and after a removal, and nothing on launch or after a switch. Its enable and disable notifications stay on the card until the user sends or removes them. Settings the user has changed are kept.

A successfully delivered notification stays visible in the card’s notification list when automatic removal is off. Its status is **Sent**. Use the card entry’s delete action to remove it from the eUICC without sending it again. Removal is reported as successful only after the card confirms the entry is absent.

**Delete local history entry** removes the saved payload and response from this app’s history. It does not remove anything from the eUICC. The app retains only the EID, ICCID, sequence number and a SHA-256 hash as a delivery receipt, so later automatic processing does not resend the deleted history entry. Receipts are included in database exports; resetting the database clears them.

Automatic processing runs after the applicable profile operation or refresh. It reserves the card to read the notifications, releases it while they are sent, and reserves it again to remove entries. Profiles can be switched and downloads started while a server is slow to answer. Processing does not require the notification page to be open. It still requires a connected reader, a running app and access to the notification’s server; iOS does not guarantee execution while the app is suspended.

Before removing entries, the app checks that the same eUICC is still in the same reader and that no profile switch, download or Wi-Fi calling session needs it. Otherwise the entries stay on the card, and the next automatic run removes them without sending them again. Pausing also releases the card.

When pre-download processing is enabled, the app reads pending notifications before requesting the eUICC challenge. It holds that snapshot until the user proceeds with installation. Leaving the preview discards the snapshot. This keeps unrelated commands out of the [authenticated download session](profile-download.md).

The download, batch item or transfer can continue while delivery runs. Automatic removal waits for the download channel to close, then verifies the card and signed entries again before deleting anything.

The fixes for issues #42 and #43 are covered by automated card and network-failure simulations. Physical iOS/9eSIM V3 confirmation remains pending; these changes are newer than release 2.4.2+602.
