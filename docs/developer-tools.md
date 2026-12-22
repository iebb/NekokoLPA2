# Developer tools

Turn on **Settings > Developer Mode**, then open **Settings > Developer tools**,
or **Developer tools** in the eUICC menu of the selected reader. The code is in
`lib/devtools/`. Its text is English only and stays out of the ARB files.

| Tool | What it does |
| --- | --- |
| Card report | Reads the EID, EuiccInfo1/2, configured addresses, rules authorisation table, profiles with their policy rules and pending notifications, and measures the round trip. Can set or clear the default SM-DP+. |
| APDU console | Sends a script of commands to the ISD-R, another AID or the basic channel. |
| Protocol trace | Shows ES10, ES9+ and ES11 messages, put back together from their APDUs. |
| TLV decoder | Decodes pasted hex or Base64. Nothing leaves the app. |

The card tools work on the reader selected on the main screen and refuse to run
while something else is using it, including Wi-Fi calling.

## Console scripts

One command per line; `#` starts a comment. On the ISD-R a line may be a bare
ES10 request, which is wrapped in STORE DATA:

```
BF3E035C015A    # GetEID
80E2910003BF2200
```

A script runs on one channel, opened before it and closed after it, so a SELECT
applies to the lines that follow. The channel number in CLA is filled in, long
data is split, and `61xx` and `6Cxx` are followed up. The protocol trace shows
the APDUs that were really sent.

Reads are sent at once. Everything else asks first, including any command the
app does not recognise, and commands that delete profiles are marked as such.

Readers differ in what they allow: OMAPI, Telephony, QRTR, Linklan and SE HAL
readers have no basic channel, and SE HAL only passes reads.

## What is recorded

While Developer Mode is on, the trace keeps the latest 3000 exchanges, up to
4 MB, in memory only. It does not cover the commands of a Wi-Fi calling session,
which would include SIM authentication results, nor the package loading that
the SE HAL does natively. Linklan readers build APDUs in firmware, so theirs are
shown in an equivalent form.

The tools show real identifiers, whatever the redaction settings say. Copying a
trace or report offers two forms:

- **For sharing** keeps names, structure, sizes, status and timing. Values are
  included only for EuiccInfo1, EuiccInfo2 and the rules authorisation table,
  which describe the chip and not its owner. The AID, ATR and server host name
  are included.
- **Complete** has every byte. Do not post it.

Console responses are copied as they are.
