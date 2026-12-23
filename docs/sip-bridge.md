# SIP bridge

The Wi-Fi calling session on iPhone and Android can register with a SIP server of your own, so
that a softphone or PBX makes and receives calls on the SIM in the reader.

```
softphone ── SIP server ── NekokoLPA 2 (phone + reader) ── carrier VoWiFi
```

The app is an ordinary SIP account to the server. It needs no public address
or port forwarding.

## Where it works

| Platform | SIP bridge | Calls | SMS over Wi-Fi |
| --- | --- | --- | --- |
| iOS, iPadOS | Yes | Yes | Yes |
| Android | Yes | Yes | Yes |
| macOS, Windows, Linux | No | No | Yes, a separate opt-in feature ([desktop IMS](desktop-ims.md)) |
| Web | No | No | No |

The reader must open the SIM's basic channel. OMAPI, LinkLan, QRTR and the
rooted Telephony and SE HAL paths cannot be used.

## Set up

1. Create an account (extension) for the app on the SIP server.
2. In the app, open **Wi-Fi calling → Connection settings → SIP bridge**, turn
   it on and enter the server, transport, user name and password. The server is
   a host name, `host:port` or an IP address. Without a port, UDP and TCP use
   SRV records and then 5060; TLS uses 5061. Android does not look up SRV
   records: enter the port if your server depends on them.
3. To receive calls, enter the extension to ring. The app rings too, and
   whichever side answers first takes the call. The SIP side shows the caller's
   number as the display name.
4. To place calls, turn on **Let the SIP server call out on this SIM**. Dial the
   number through the app's account.
5. Connect. The connection card shows the state of the SIP account.

Settings are kept per SIM. The password is kept in the iOS Keychain, or
encrypted with an Android Keystore key.

Example for Asterisk (`pjsip.conf` and `extensions.conf`). Dialling 9 and a
number calls out; calls from the SIM ring extension 100:

```ini
[gateway]
type=endpoint
context=from-gateway
disallow=all
allow=alaw,ulaw
auth=gateway
aors=gateway
direct_media=no

[gateway]
type=auth
auth_type=userpass
username=gateway
password=change-me

[gateway]
type=aor
max_contacts=1
remove_existing=yes
```

```ini
[from-gateway]
exten => 100,1,Dial(PJSIP/100)

[internal]
exten => _9.,1,Dial(PJSIP/${EXTEN:1}@gateway)
```

## Limits

- The app must stay open in the foreground with the reader attached. It keeps
  the screen on while the bridge runs. The system suspends it in the
  background.
- One call at a time, as on the SIM's line. A second call gets 486 Busy Here.
- G.711 (A-law or mu-law) and RFC 4733 or SIP INFO DTMF on the SIP side.
- TLS protects signalling only. Audio between the phone and the SIP server is
  plain RTP, so use a trusted network or a VPN.
- SIP traffic does not use the SOCKS5 proxy configured for the carrier.
- Emergency calls are refused.

## Access to the line

Outgoing calls are off by default because they are charged to the SIM. When
they are on, the server decides who may call: restrict the dialplan there.

The app answers SIP requests only from the addresses the configured server
resolves to, and accepts audio only from the address in the call's SDP or from
the server. It stops retrying when the server refuses the password.

## Responses to calls from the SIP server

| Response | Meaning |
| --- | --- |
| 403 | Outgoing calls are off |
| 484 | The dialled user part is not a phone number |
| 486 | The line is in use |
| 488 | No G.711 codec offered |
| 503 | Wi-Fi calling is not connected |

## Tests

`go test ./internal/vowifi/sipbridge .` in `mobilecore/` covers the account,
media and call handling against a SIP server on loopback, and the whole engine
against a carrier stand-in. `TestAsteriskInterop` runs when
`SIP_BRIDGE_ASTERISK=host:port` names an Asterisk with the endpoint above,
password `bridge-secret`, and a loud tone on extension 100. Once it prints
`READY outgoing`, originate a call to `PJSIP/+447700900123@gateway` that plays
the tone, and hang up after a few seconds.
