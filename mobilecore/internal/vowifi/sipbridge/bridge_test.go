package sipbridge

import (
	"bytes"
	"context"
	"crypto/tls"
	"crypto/x509"
	"encoding/binary"
	"errors"
	"fmt"
	"net"
	"net/http/httptest"
	"net/netip"
	"strings"
	"sync"
	"testing"
	"time"

	"github.com/emiago/sipgo"
	"github.com/emiago/sipgo/sip"
	"github.com/icholy/digest"
	"proletarius.local/core/internal/vowifi/voicemedia"
)

// fakeLine is the carrier leg. Tests move it through call states by hand.
type fakeLine struct {
	mu       sync.Mutex
	ready    bool
	dialErr  error
	call     Call
	dialled  []string
	digits   string
	answered int
	rejected int
	hangups  int
	uplink   int  // frames received from the SIP side
	loud     bool // a non-silent frame arrived
}

func (l *fakeLine) Ready() bool { l.mu.Lock(); defer l.mu.Unlock(); return l.ready }
func (l *fakeLine) Dial(_ context.Context, number string) error {
	l.mu.Lock()
	defer l.mu.Unlock()
	if l.dialErr != nil {
		return l.dialErr
	}
	l.dialled = append(l.dialled, number)
	l.call = Call{ID: "carrier-out", State: "outgoing", Direction: "outgoing", Peer: number}
	return nil
}
func (l *fakeLine) Answer(context.Context) error {
	l.mu.Lock()
	defer l.mu.Unlock()
	if l.call.State != "incoming" {
		return errors.New("no incoming call")
	}
	l.answered++
	l.call.State, l.call.MediaReady = "active", true
	return nil
}
func (l *fakeLine) Reject() error {
	l.mu.Lock()
	defer l.mu.Unlock()
	l.rejected++
	l.call.State = "ended"
	return nil
}
func (l *fakeLine) Hangup(context.Context) error {
	l.mu.Lock()
	defer l.mu.Unlock()
	l.hangups++
	l.call.State = "ended"
	return nil
}
func (l *fakeLine) DTMF(_ context.Context, digit string) error {
	l.mu.Lock()
	defer l.mu.Unlock()
	l.digits += digit
	return nil
}
func (l *fakeLine) Call() Call { l.mu.Lock(); defer l.mu.Unlock(); return l.call }
func (l *fakeLine) WritePCM(frame []byte) error {
	l.mu.Lock()
	defer l.mu.Unlock()
	l.uplink++
	if len(frame) != pcmFrameBytes {
		panic("carrier leg takes 20 ms frames only")
	}
	if !bytes.Equal(frame, make([]byte, pcmFrameBytes)) {
		l.loud = true
	}
	return nil
}
func (l *fakeLine) ReadPCM() []byte {
	time.Sleep(20 * time.Millisecond)
	return tone(160)
}
func (l *fakeLine) set(change func(*Call)) { l.mu.Lock(); change(&l.call); l.mu.Unlock() }
func (l *fakeLine) get(read func(*fakeLine) bool) func() bool {
	return func() bool { l.mu.Lock(); defer l.mu.Unlock(); return read(l) }
}

func tone(samples int) []byte {
	pcm := make([]byte, samples*2)
	for i := 0; i < samples; i++ {
		value := int16(8000)
		if i%8 >= 4 {
			value = -8000
		}
		binary.LittleEndian.PutUint16(pcm[i*2:], uint16(value))
	}
	return pcm
}

// pbx is a registrar and call peer on loopback.
type pbx struct {
	t         *testing.T
	transport string
	addr      string
	client    *sipgo.Client
	contact   chan sip.Uri
	invites   chan *incomingInvite
	dialogs   *sipgo.DialogServerCache
	outgoing  *sipgo.DialogClientCache
	mu        sync.Mutex
	registers int
	password  string
}

type incomingInvite struct {
	req  *sip.Request
	tx   sip.ServerTransaction
	done chan struct{}
}

func newPBX(t *testing.T, transport string) *pbx {
	t.Helper()
	p := &pbx{t: t, transport: transport, password: "secret", contact: make(chan sip.Uri, 8), invites: make(chan *incomingInvite, 4)}
	ua, err := sipgo.NewUA(sipgo.WithUserAgent("pbx"), sipgo.WithUserAgentHostname("127.0.0.1"))
	if err != nil {
		t.Fatal(err)
	}
	server, err := sipgo.NewServer(ua)
	if err != nil {
		t.Fatal(err)
	}
	server.OnRegister(p.onRegister)
	server.OnOptions(func(req *sip.Request, tx sip.ServerTransaction) {
		_ = tx.Respond(sip.NewResponseFromRequest(req, 200, "OK", nil))
	})
	server.OnInvite(func(req *sip.Request, tx sip.ServerTransaction) {
		in := &incomingInvite{req: req, tx: tx, done: make(chan struct{})}
		p.invites <- in
		<-in.done
	})
	server.OnAck(func(req *sip.Request, tx sip.ServerTransaction) { _ = p.dialogs.ReadAck(req, tx) })
	server.OnBye(func(req *sip.Request, tx sip.ServerTransaction) {
		if err := p.dialogs.ReadBye(req, tx); err != nil {
			_ = p.outgoing.ReadBye(req, tx)
		}
	})
	if transport == "udp" {
		conn, listenErr := net.ListenPacket("udp", "127.0.0.1:0")
		if listenErr != nil {
			t.Fatal(listenErr)
		}
		p.addr = conn.LocalAddr().String()
		go func() { _ = server.ServeUDP(conn) }()
	} else {
		listener, listenErr := net.Listen("tcp", "127.0.0.1:0")
		if listenErr != nil {
			t.Fatal(listenErr)
		}
		p.addr = listener.Addr().String()
		if transport == "tls" {
			cert, _ := loopbackCertificate(t)
			secure := tls.NewListener(listener, &tls.Config{Certificates: []tls.Certificate{cert}})
			go func() { _ = server.ServeTLS(secure) }()
		} else {
			go func() { _ = server.ServeTCP(listener) }()
		}
		t.Cleanup(func() { _ = listener.Close() })
	}
	address := netip.MustParseAddrPort(p.addr)
	options := []sipgo.ClientOption{}
	if transport == "udp" {
		options = append(options, sipgo.WithClientConnectionAddr(p.addr))
	}
	if p.client, err = sipgo.NewClient(ua, options...); err != nil {
		t.Fatal(err)
	}
	contact := sip.ContactHeader{Address: sip.Uri{Scheme: "sip", User: "pbx", Host: "127.0.0.1", Port: int(address.Port())}}
	p.dialogs, p.outgoing = sipgo.NewDialogServerCache(p.client, contact), sipgo.NewDialogClientCache(p.client, contact)
	t.Cleanup(func() { _ = ua.Close() })
	return p
}

func (p *pbx) onRegister(req *sip.Request, tx sip.ServerTransaction) {
	p.mu.Lock()
	p.registers++
	password := p.password
	p.mu.Unlock()
	challenge := &digest.Challenge{Realm: "pbx", Nonce: "abc123", Algorithm: "MD5", QOP: []string{"auth"}}
	header := req.GetHeader("Authorization")
	if header == nil {
		res := sip.NewResponseFromRequest(req, 401, "Unauthorized", nil)
		res.AppendHeader(sip.NewHeader("WWW-Authenticate", challenge.String()))
		_ = tx.Respond(res)
		return
	}
	given, err := digest.ParseCredentials(header.Value())
	if err != nil {
		p.t.Errorf("credentials: %v", err)
		return
	}
	want, _ := digest.Digest(challenge, digest.Options{Method: "REGISTER", URI: given.URI, Username: "gateway", Password: password, Cnonce: given.Cnonce, Count: given.Nc})
	if want == nil || given.Response != want.Response {
		_ = tx.Respond(sip.NewResponseFromRequest(req, 403, "Forbidden", nil))
		return
	}
	res := sip.NewResponseFromRequest(req, 200, "OK", nil)
	res.AppendHeader(sip.NewHeader("Expires", "300"))
	_ = tx.Respond(res)
	if expires := req.GetHeader("Expires"); expires != nil && expires.Value() != "0" {
		p.contact <- req.Contact().Address
	}
}

// loopbackCertificate borrows httptest's certificate for 127.0.0.1.
func loopbackCertificate(t *testing.T) (tls.Certificate, *x509.CertPool) {
	t.Helper()
	server := httptest.NewTLSServer(nil)
	defer server.Close()
	roots := x509.NewCertPool()
	roots.AddCert(server.Certificate())
	return server.TLS.Certificates[0], roots
}

type harness struct {
	pbx    *pbx
	line   *fakeLine
	bridge *Bridge
	target sip.Uri // the registered contact
}

func start(t *testing.T, transport string, change func(*Config)) *harness {
	t.Helper()
	p := newPBX(t, transport)
	cfg := Config{Enabled: true, Server: p.addr, Transport: transport, Username: "gateway", Password: "secret", ForwardTo: "100", AllowOutgoing: true}
	if change != nil {
		change(&cfg)
	}
	cfg, err := cfg.Normalize()
	if err != nil {
		t.Fatal(err)
	}
	line := &fakeLine{ready: true, call: Call{State: "idle"}}
	bridge := New(cfg, line, func() {})
	if transport == "tls" {
		_, roots := loopbackCertificate(t)
		bridge.tls = &tls.Config{RootCAs: roots}
	}
	ctx, cancel := context.WithCancel(context.Background())
	stopped := make(chan struct{})
	go func() { defer close(stopped); bridge.Run(ctx) }()
	t.Cleanup(func() {
		cancel()
		select {
		case <-stopped:
		case <-time.After(12 * time.Second):
			t.Error("bridge did not stop")
		}
	})
	h := &harness{pbx: p, line: line, bridge: bridge}
	select {
	case h.target = <-p.contact:
	case <-time.After(5 * time.Second):
		t.Fatalf("no registration: %+v", bridge.Status())
	}
	eventually(t, "registered", func() bool { return bridge.Status().State == "registered" })
	return h
}

func eventually(t *testing.T, what string, check func() bool) {
	t.Helper()
	for deadline := time.Now().Add(6 * time.Second); time.Now().Before(deadline); time.Sleep(10 * time.Millisecond) {
		if check() {
			return
		}
	}
	t.Fatalf("timed out waiting for: %s", what)
}

// phone is the RTP endpoint of a softphone behind the PBX.
func phone(t *testing.T) (*mediaSession, func() int) {
	t.Helper()
	var mu sync.Mutex
	frames := 0
	loopback := netip.MustParseAddr("127.0.0.1")
	media, err := newMediaSession(loopback, loopback, func(frame []byte) {
		if !bytes.Equal(frame, make([]byte, pcmFrameBytes)) {
			mu.Lock()
			frames++
			mu.Unlock()
		}
	}, nil)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(media.Close)
	return media, func() int { mu.Lock(); defer mu.Unlock(); return frames }
}

func (h *harness) dial(t *testing.T, number string, media *mediaSession, responses chan<- int) (*sipgo.DialogClientSession, context.CancelFunc, <-chan error) {
	t.Helper()
	target := h.target
	target.User = number
	req := sip.NewRequest(sip.INVITE, target)
	req.SetTransport(strings.ToUpper(h.pbx.transport))
	req.SetDestination(fmt.Sprintf("%s:%d", h.target.Host, h.target.Port))
	req.AppendHeader(sdpHeader())
	req.SetBody(media.SDP())
	ctx, cancel := context.WithCancel(context.Background())
	dialog, err := h.pbx.outgoing.WriteInvite(ctx, req)
	if err != nil {
		t.Fatal(err)
	}
	result := make(chan error, 1)
	go func() {
		result <- dialog.WaitAnswer(ctx, sipgo.AnswerOptions{OnResponse: func(res *sip.Response) error {
			if responses != nil {
				responses <- res.StatusCode
			}
			return nil
		}})
	}()
	t.Cleanup(cancel)
	return dialog, cancel, result
}

func wait(t *testing.T, result <-chan error) error {
	t.Helper()
	select {
	case err := <-result:
		return err
	case <-time.After(6 * time.Second):
		t.Fatal("no final response")
		return nil
	}
}

func rejection(t *testing.T, err error) int {
	t.Helper()
	var refused *sipgo.ErrDialogResponse
	if !errors.As(err, &refused) {
		t.Fatalf("expected a SIP rejection, got %v", err)
	}
	return refused.Res.StatusCode
}

func TestOutgoingCallFromSIPServer(t *testing.T) {
	for _, transport := range []string{"udp", "tcp"} {
		t.Run(transport, func(t *testing.T) {
			h := start(t, transport, nil)
			media, heard := phone(t)
			responses := make(chan int, 10)
			dialog, _, result := h.dial(t, "+447700900123", media, responses)
			eventually(t, "carrier dial", h.line.get(func(l *fakeLine) bool { return len(l.dialled) == 1 && l.dialled[0] == "+447700900123" }))
			if !h.bridge.Owns() {
				t.Fatal("the SIP side must own the call it placed")
			}
			h.line.set(func(c *Call) { c.State = "early" })
			for code := 0; code != 180; {
				select {
				case code = <-responses:
				case <-time.After(3 * time.Second):
					t.Fatal("no 180 Ringing")
				}
			}
			h.line.set(func(c *Call) { c.State, c.MediaReady = "active", true })
			if err := wait(t, result); err != nil {
				t.Fatal(err)
			}
			if err := dialog.Ack(context.Background()); err != nil {
				t.Fatal(err)
			}
			if err := media.SetRemote(dialog.InviteResponse.Body()); err != nil {
				t.Fatal(err)
			}
			media.Start()
			// 30 ms packets must still reach the carrier as 20 ms frames.
			for i := 0; i < 10; i++ {
				_ = media.WritePCM(tone(240))
				time.Sleep(10 * time.Millisecond)
			}
			eventually(t, "audio both ways", func() bool {
				return heard() > 5 && h.line.get(func(l *fakeLine) bool { return l.loud && l.uplink >= 15 })()
			})
			// Three packets of one key press count once.
			for i, duration := range []uint16{160, 320, 800} {
				payload := []byte{5, 10, 0, 0}
				binary.BigEndian.PutUint16(payload[2:], duration)
				sendRTP(t, media, 101, uint16(9000+i), 4242, payload)
			}
			eventually(t, "DTMF", h.line.get(func(l *fakeLine) bool { return l.digits == "5" }))
			if err := dialog.Bye(context.Background()); err != nil {
				t.Fatal(err)
			}
			eventually(t, "carrier hangup", h.line.get(func(l *fakeLine) bool { return l.hangups == 1 }))
			eventually(t, "release", func() bool { return !h.bridge.Owns() })
			if h.line.get(func(l *fakeLine) bool { return l.digits != "5" })() {
				t.Fatal("repeated DTMF packets counted as new keys")
			}
		})
	}
}

func sendRTP(t *testing.T, m *mediaSession, payloadType byte, sequence uint16, stamp uint32, payload []byte) {
	t.Helper()
	packet := make([]byte, 12)
	packet[0], packet[1] = 0x80, payloadType
	binary.BigEndian.PutUint16(packet[2:], sequence)
	binary.BigEndian.PutUint32(packet[4:], stamp)
	m.mu.Lock()
	remote := m.remote.addr
	m.mu.Unlock()
	if _, err := m.conn.WriteToUDPAddrPort(append(packet, payload...), remote); err != nil {
		t.Fatal(err)
	}
}

func TestSIPCallerCancels(t *testing.T) {
	h := start(t, "udp", nil)
	media, _ := phone(t)
	responses := make(chan int, 10)
	_, cancel, result := h.dial(t, "5551234", media, responses)
	eventually(t, "carrier dial", h.line.get(func(l *fakeLine) bool { return len(l.dialled) == 1 }))
	h.line.set(func(c *Call) { c.State = "early" })
	for code := 0; code != 180; code = <-responses {
	}
	cancel()
	if err := wait(t, result); !errors.Is(err, context.Canceled) {
		t.Fatalf("cancel result: %v", err)
	}
	eventually(t, "carrier hangup", h.line.get(func(l *fakeLine) bool { return l.hangups == 1 }))
	eventually(t, "release", func() bool { return !h.bridge.Owns() })
}

func TestCarrierHangsUpBridgedCall(t *testing.T) {
	h := start(t, "udp", nil)
	media, _ := phone(t)
	dialog, _, result := h.dial(t, "5551234", media, nil)
	eventually(t, "carrier dial", h.line.get(func(l *fakeLine) bool { return len(l.dialled) == 1 }))
	h.line.set(func(c *Call) { c.State, c.MediaReady = "active", true })
	if err := wait(t, result); err != nil {
		t.Fatal(err)
	}
	if err := dialog.Ack(context.Background()); err != nil {
		t.Fatal(err)
	}
	h.line.set(func(c *Call) { c.State = "ended" })
	select {
	case <-dialog.Context().Done():
	case <-time.After(5 * time.Second):
		t.Fatal("no BYE reached the SIP server")
	}
}

func TestSIPDialRefusals(t *testing.T) {
	media := func(t *testing.T) *mediaSession { m, _ := phone(t); return m }
	t.Run("outgoing disabled", func(t *testing.T) {
		h := start(t, "udp", func(c *Config) { c.AllowOutgoing = false })
		_, _, result := h.dial(t, "5551234", media(t), nil)
		if code := rejection(t, wait(t, result)); code != 403 {
			t.Fatal(code)
		}
		if h.line.get(func(l *fakeLine) bool { return len(l.dialled) > 0 })() {
			t.Fatal("dialled although outgoing calls are off")
		}
	})
	t.Run("not a number", func(t *testing.T) {
		h := start(t, "udp", nil)
		_, _, result := h.dial(t, "alice", media(t), nil)
		if code := rejection(t, wait(t, result)); code != 484 {
			t.Fatal(code)
		}
	})
	t.Run("line not ready", func(t *testing.T) {
		h := start(t, "udp", nil)
		h.line.mu.Lock()
		h.line.ready = false
		h.line.mu.Unlock()
		_, _, result := h.dial(t, "5551234", media(t), nil)
		if code := rejection(t, wait(t, result)); code != 503 {
			t.Fatal(code)
		}
	})
	t.Run("carrier busy", func(t *testing.T) {
		h := start(t, "udp", nil)
		_, _, result := h.dial(t, "5551234", media(t), nil)
		eventually(t, "carrier dial", h.line.get(func(l *fakeLine) bool { return len(l.dialled) == 1 }))
		h.line.set(func(c *Call) { c.State, c.RejectCode = "failed", 486 })
		if code := rejection(t, wait(t, result)); code != 486 {
			t.Fatal(code)
		}
	})
}

func (h *harness) ring(t *testing.T) *incomingInvite {
	t.Helper()
	h.line.set(func(c *Call) {
		*c = Call{ID: "carrier-in", State: "incoming", Direction: "incoming", Peer: "+447700900456"}
	})
	h.bridge.Observe(h.line.Call())
	h.bridge.Observe(h.line.Call()) // repeated snapshots ring once
	select {
	case in := <-h.pbx.invites:
		t.Cleanup(func() {
			select {
			case <-in.done:
			default:
				close(in.done)
			}
		})
		if in.req.Recipient.User != "100" || in.req.From().DisplayName != "+447700900456" {
			t.Fatalf("INVITE for %q from %q", in.req.Recipient.User, in.req.From().DisplayName)
		}
		if identity := in.req.GetHeader("P-Asserted-Identity"); identity == nil || !strings.Contains(identity.Value(), "+447700900456") {
			t.Fatal("caller number missing")
		}
		return in
	case <-time.After(5 * time.Second):
		t.Fatal("no INVITE reached the SIP server")
		return nil
	}
}

func TestIncomingCallAnsweredBySIP(t *testing.T) {
	h := start(t, "udp", nil)
	in := h.ring(t)
	if h.bridge.Owns() {
		t.Fatal("a ringing call must stay answerable in the app")
	}
	dialog, err := h.pbx.dialogs.ReadInvite(in.req, in.tx)
	if err != nil {
		t.Fatal(err)
	}
	media, heard := phone(t)
	if err := media.SetRemote(in.req.Body()); err != nil {
		t.Fatal(err)
	}
	media.Start()
	if err := dialog.RespondSDP(media.SDP()); err != nil {
		t.Fatal(err)
	}
	eventually(t, "carrier answer", h.line.get(func(l *fakeLine) bool { return l.answered == 1 }))
	if !h.bridge.Owns() {
		t.Fatal("answered call not owned")
	}
	eventually(t, "audio both ways", func() bool {
		_ = media.WritePCM(tone(160))
		return heard() > 5 && h.line.get(func(l *fakeLine) bool { return l.loud })()
	})
	h.line.set(func(c *Call) { c.State = "ended" })
	select {
	case <-dialog.Context().Done():
	case <-time.After(5 * time.Second):
		t.Fatal("no BYE")
	}
	eventually(t, "release", func() bool { return !h.bridge.Owns() })
}

func TestIncomingCallDeclinedOrUnavailable(t *testing.T) {
	for _, test := range []struct{ code, rejected int }{{486, 1}, {603, 1}, {404, 0}, {480, 0}} {
		t.Run(fmt.Sprint(test.code), func(t *testing.T) {
			h := start(t, "udp", nil)
			in := h.ring(t)
			_ = in.tx.Respond(sip.NewResponseFromRequest(in.req, test.code, "No", nil))
			close(in.done)
			eventually(t, "session end", func() bool { h.bridge.mu.Lock(); defer h.bridge.mu.Unlock(); return h.bridge.session == nil })
			if !h.line.get(func(l *fakeLine) bool { return l.rejected == test.rejected })() {
				t.Fatalf("SIP %d: unexpected carrier rejection count", test.code)
			}
		})
	}
}

func TestIncomingCallStopsRingingSIP(t *testing.T) {
	// The caller gives up, or the user answers in the app.
	for _, state := range []string{"ended", "connecting"} {
		t.Run(state, func(t *testing.T) {
			h := start(t, "udp", nil)
			in := h.ring(t)
			cancelled := make(chan struct{})
			in.tx.OnCancel(func(*sip.Request) { close(cancelled) })
			_ = in.tx.Respond(sip.NewResponseFromRequest(in.req, 180, "Ringing", nil))
			time.Sleep(100 * time.Millisecond)
			h.line.set(func(c *Call) { c.State = state })
			select {
			case <-cancelled:
			case <-time.After(5 * time.Second):
				t.Fatal("no CANCEL reached the SIP server")
			}
			if !h.line.get(func(l *fakeLine) bool { return l.hangups == 0 && l.rejected == 0 && l.answered == 0 })() {
				t.Fatal("the app's own call was disturbed")
			}
		})
	}
}

func TestCallOverTLS(t *testing.T) {
	h := start(t, "tls", nil)
	media, _ := phone(t)
	_, cancel, result := h.dial(t, "+447700900123", media, nil)
	eventually(t, "dial", h.line.get(func(l *fakeLine) bool { return l.call.State != "idle" }))
	cancel()
	_ = wait(t, result)
}

func TestUntrustedCertificateIsRefused(t *testing.T) {
	p := newPBX(t, "tls")
	cfg, _ := Config{Server: p.addr, Transport: "tls", Username: "gateway", Password: "secret"}.Normalize()
	bridge := New(cfg, &fakeLine{}, func() {})
	ctx, cancel := context.WithCancel(context.Background())
	finished := make(chan struct{})
	go func() { defer close(finished); bridge.Run(ctx) }()
	defer func() { cancel(); <-finished }()
	eventually(t, "refusal", func() bool { return bridge.Status().Error == "The SIP server's certificate is not trusted" })
	p.mu.Lock()
	defer p.mu.Unlock()
	if p.registers != 0 {
		t.Fatal("credentials went to an untrusted server")
	}
}

func TestWrongPasswordStopsRetrying(t *testing.T) {
	p := newPBX(t, "udp")
	p.mu.Lock()
	p.password = "different"
	p.mu.Unlock()
	cfg, _ := Config{Server: p.addr, Username: "gateway", Password: "secret"}.Normalize()
	bridge := New(cfg, &fakeLine{}, func() {})
	finished := make(chan struct{})
	go func() { defer close(finished); bridge.Run(context.Background()) }()
	select {
	case <-finished:
	case <-time.After(5 * time.Second):
		t.Fatal("kept retrying a refused password")
	}
	if status := bridge.Status(); status.State != "failed" || status.Error != errCredentials.Error() {
		t.Fatalf("status: %+v", status)
	}
	p.mu.Lock()
	defer p.mu.Unlock()
	if p.registers != 2 {
		t.Fatalf("%d REGISTER requests, want the challenge and one answer", p.registers)
	}
}

func TestOnlyTheServerMayCall(t *testing.T) {
	a := &account{trusted: map[netip.Addr]bool{netip.MustParseAddr("192.0.2.1"): true}}
	for source, want := range map[string]bool{"192.0.2.1:5060": true, "192.0.2.1:40000": true, "192.0.2.2:5060": false, "": false} {
		req := sip.NewRequest(sip.INVITE, sip.Uri{User: "1", Host: "x"})
		req.SetSource(source)
		if got := a.fromServer(req); got != want {
			t.Errorf("fromServer(%q) = %v", source, got)
		}
	}
}

func TestRTPFromStrangersIsIgnored(t *testing.T) {
	loopback := netip.MustParseAddr("127.0.0.1")
	received := make(chan struct{}, 1)
	media, err := newMediaSession(loopback, netip.MustParseAddr("192.0.2.1"), func([]byte) { received <- struct{}{} }, nil)
	if err != nil {
		t.Fatal(err)
	}
	defer media.Close()
	if err := media.SetRemote([]byte("v=0\r\nc=IN IP4 192.0.2.9\r\nm=audio 4000 RTP/AVP 8\r\n")); err != nil {
		t.Fatal(err)
	}
	media.Start()
	stranger, err := net.Dial("udp", media.conn.LocalAddr().String())
	if err != nil {
		t.Fatal(err)
	}
	defer stranger.Close()
	_, _ = stranger.Write(append([]byte{0x80, 8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1}, voicemedia.EncodeG711(tone(160), true)...))
	select {
	case <-received:
		t.Fatal("accepted audio from an unrelated address")
	case <-time.After(200 * time.Millisecond):
	}
	media.mu.Lock()
	defer media.mu.Unlock()
	if media.remote.addr.String() != "192.0.2.9:4000" {
		t.Fatalf("a stranger redirected our audio to %s", media.remote.addr)
	}
}

func TestParseSDP(t *testing.T) {
	media, err := parseSDP([]byte("v=0\r\nc=IN IP4 203.0.113.5\r\nm=audio 4000 RTP/AVP 9 0 8 96\r\na=rtpmap:96 telephone-event/8000\r\na=sendonly\r\nm=video 5000 RTP/AVP 97\r\nc=IN IP4 203.0.113.9\r\na=sendrecv\r\n"))
	if err != nil || media.addr.String() != "203.0.113.5:4000" || media.codec != payloadPCMU || media.dtmf != 96 || !media.held {
		t.Fatalf("%+v %v", media, err)
	}
	for _, bad := range []string{"", "v=0\r\nc=IN IP4 203.0.113.5\r\nm=audio 4000 RTP/AVP 9\r\n", "v=0\r\nm=audio 4000 RTP/AVP 8\r\n", "c=IN IP4 203.0.113.5\r\nm=audio 4000 RTP/SAVP 8\r\n", "c=IN IP4 203.0.113.5\r\nm=audio 0 RTP/AVP 8\r\n"} {
		if _, err := parseSDP([]byte(bad)); err == nil {
			t.Errorf("accepted %q", bad)
		}
	}
}

func TestConfigAndNumbers(t *testing.T) {
	good := Config{Server: "pbx.example.com", Username: "6001"}
	if cfg, err := good.Normalize(); err != nil || cfg.Transport != "udp" || cfg.AuthUser != "6001" {
		t.Fatalf("%+v %v", cfg, err)
	}
	for _, bad := range []Config{{Username: "a"}, {Server: "h"}, {Server: "h", Username: "a b"}, {Server: "h", Username: "a", Transport: "ws"},
		{Server: "h;x", Username: "a"}, {Server: "h:99999", Username: "a"}, {Server: "h", Username: "a", ForwardTo: "1>\r\nX: y"}} {
		if _, err := bad.Normalize(); err == nil {
			t.Errorf("accepted %+v", bad)
		}
	}
	for input, want := range map[string]string{"+44 7700-900123": "+447700900123", "%2B44123": "+44123", "*100%23": "*100#", "0123;phone-context=+44": "0123", "alice": "", "": "", "12+3": "", "+": ""} {
		got, ok := dialableNumber(input)
		if ok != (want != "") || ok && got != want {
			t.Errorf("dialableNumber(%q) = %q, %v", input, got, ok)
		}
	}
}
