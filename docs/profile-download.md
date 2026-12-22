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
- **Policy rules.** A profile can say that it cannot be disabled (PPR1) or
  deleted (PPR2). The card must allow the profile's owner to set each rule, in
  its Rules Authorisation Table, and must not forbid the rule in EUICCInfo2.
  Otherwise the session is cancelled with `pprNotAllowed`.
- **Consent.** The user must accept these limits before the installation starts,
  whether or not the card's table asks for consent. A retry whose profile brings
  more limits than were accepted is stopped.

If the card does not return its table, the user is still asked, and the card
decides during installation.

TLS certificates are not checked: SM-DP+ servers use GSMA roots that platforms
do not carry, and the card authenticates the server.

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
