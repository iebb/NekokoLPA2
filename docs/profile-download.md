# Adding a profile

The download page (`lib/pages/download_profile_page.dart`) takes an activation
code from a QR code, a picture, the clipboard or the keyboard.
`ActivationCode.findIn` also finds a code inside a message or a setup link. The
server address and matching ID can be typed under "Enter the details by hand".

## Checks before installing

`lib/logic/download_checks.dart` holds the checks SGP.22 leaves to the LPA. The
download page, batch download and carrier transfer all run them.

- **Server identity.** When the activation code has an SM-DP+ OID, the server's
  certificate must carry the same one in its subjectAltName. The check runs
  before the card talks to the server, so a mismatch leaves no session on it.
- **Consent.** A profile can say that it cannot be disabled (PPR1) or deleted
  (PPR2). The user must accept these limits before the installation starts. A retry whose profile brings
  more limits than were accepted is stopped.

Whether the card allows the profile's owner to set these limits is not checked
beforehand. The card decides during installation.

TLS certificates are not checked: SM-DP+ servers use GSMA roots that platforms
do not carry, and the card authenticates the server.

## Keeping the authenticated card session

A single download, each batch item and a carrier transfer keep one logical
channel open from authentication through installation. After
`AuthenticateServer`, the next card operation is `PrepareDownload`.
Reconnecting, selecting ISD-R again or reading notifications in that gap can
invalidate the session on some cards, even if the extra command succeeds.

If the original interactive preview expires, the app can authenticate once
more when `PrepareDownload` returns `noSession (4)` or the channel returns
`6881`. Recovery requires a known EID and ICCID, checks both identities and
rechecks the accepted policy rules. It runs before requesting the bound
profile package. This recovery is disabled for SE HAL writes.

## Without an activation code

- When the card has a default SM-DP+ address, the page offers to ask that
  server. The matching ID is then empty and the server goes by the EID.
- Discovery (press and hold +) asks the SM-DS configured on the card and the
  GSMA root, and merges the answers. Many cards come with a test SM-DS, so its
  failure alone is not reported.

## Error messages

`FriendlyError` turns SM-DP+ status codes, installation results and connection
errors into a sentence that says what to do. The original text is under
"Technical details", which starts open in Developer Mode, and in the log.
