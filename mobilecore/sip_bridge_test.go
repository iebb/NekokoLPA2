package mobilecore

import (
	"bytes"
	"context"
	"encoding/binary"
	"encoding/json"
	"errors"
	"fmt"
	"net"
	"os"
	"strings"
	"sync/atomic"
	"testing"
	"time"

	"github.com/emiago/sipgo"
	"github.com/emiago/sipgo/sip"
	"proletarius.local/core/internal/vowifi/imscore"
	"proletarius.local/core/internal/vowifi/policy"
	imssim "proletarius.local/core/internal/vowifi/sim"
	"proletarius.local/core/internal/vowifi/sipbridge"
	"proletarius.local/core/internal/vowifi/voicemedia"
)

// wire is one end of an in-memory tunnel between two userspace IP stacks.
type wire struct{ in, out chan []byte }

func (w wire) SendInnerPacket(packet []byte) error {
	select {
	case w.out <- append([]byte(nil), packet...):
		return nil
	default:
		return errors.New("wire is full")
	}
}
func (w wire) InnerPackets() <-chan []byte { return w.in }

// newTunnel links a carrier and a UE the way the ePDG tunnel does.
func newTunnel(t *testing.T) (carrierSide, ueSide *imscore.UserspaceIMSNetwork) {
	t.Helper()
	a, b := make(chan []byte, 1024), make(chan []byte, 1024)
	carrierSide, err := imscore.NewUserspaceIMSNetwork(carrierIP, wire{a, b})
	if err != nil {
		t.Fatal(err)
	}
	ueSide, err = imscore.NewUserspaceIMSNetwork(ueIP, wire{b, a})
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = ueSide.Close(); _ = carrierSide.Close() })
	return carrierSide, ueSide
}

var carrierIP, ueIP = net.IPv4(10, 9, 0, 1), net.IPv4(10, 9, 0, 2)

// namedListener remembers the addresses of its connections. The userspace
// stack forgets them on close, which sipgo's transport log cannot handle.
type namedListener struct{ net.Listener }
type namedConn struct {
	net.Conn
	local, remote net.Addr
}

func (l namedListener) Accept() (net.Conn, error) {
	conn, err := l.Listener.Accept()
	if err != nil {
		return nil, err
	}
	return namedConn{conn, conn.LocalAddr(), conn.RemoteAddr()}, nil
}
func (c namedConn) LocalAddr() net.Addr  { return c.local }
func (c namedConn) RemoteAddr() net.Addr { return c.remote }

type noAKA struct{}

func (noAKA) CalculateAKA(_, _ []byte) (imssim.AKAResult, error) {
	return imssim.AKAResult{}, errors.New("the loopback carrier does not challenge")
}

// fakeCarrier is a minimal P-CSCF. It answers every call and echoes its audio.
type fakeCarrier struct {
	addr    string
	dialled chan string
	ended   chan struct{}
	conn    atomic.Pointer[string]
	client  *sipgo.Client
	heard   atomic.Int64 // packets that carried sound, not silence
	network *imscore.UserspaceIMSNetwork
	ue      *imscore.UserspaceIMSNetwork
	rtpPort atomic.Int32
}

func newFakeCarrier(t *testing.T) *fakeCarrier {
	t.Helper()
	ua, err := sipgo.NewUA(sipgo.WithUserAgentHostname("ims.example.test"))
	if err != nil {
		t.Fatal(err)
	}
	server, err := sipgo.NewServer(ua)
	if err != nil {
		t.Fatal(err)
	}
	c := &fakeCarrier{addr: carrierIP.String() + ":5060", dialled: make(chan string, 4), ended: make(chan struct{}, 4)}
	c.network, c.ue = newTunnel(t)
	ok := func(req *sip.Request, tx sip.ServerTransaction) {
		_ = tx.Respond(sip.NewResponseFromRequest(req, 200, "OK", nil))
	}
	server.OnRegister(func(req *sip.Request, tx sip.ServerTransaction) {
		source := req.Source()
		c.conn.Store(&source)
		res := sip.NewResponseFromRequest(req, 200, "OK", nil)
		res.AppendHeader(sip.NewHeader("Expires", "3600"))
		_ = tx.Respond(res)
	})
	server.OnOptions(ok)
	server.OnAck(func(*sip.Request, sip.ServerTransaction) {})
	server.OnBye(func(req *sip.Request, tx sip.ServerTransaction) { ok(req, tx); c.ended <- struct{}{} })
	server.OnInvite(func(req *sip.Request, tx sip.ServerTransaction) {
		c.dialled <- req.Recipient.String()
		_ = tx.Respond(sip.NewResponseFromRequest(req, 180, "Ringing", nil))
		time.Sleep(150 * time.Millisecond)
		res := sip.NewSDPResponseFromRequest(req, c.echo(t))
		res.AppendHeader(sip.NewHeader("Contact", "<sip:carrier@"+c.addr+";transport=tcp>"))
		_ = tx.Respond(res)
	})
	listener, err := c.network.ListenTCP(context.Background(), &net.TCPAddr{Port: 5060})
	if err != nil {
		t.Fatal(err)
	}
	go func() { _ = server.ServeTCP(namedListener{listener}) }()
	if c.client, err = sipgo.NewClient(ua); err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = listener.Close(); _ = ua.Close() })
	return c
}

// echo returns the SDP of an RTP endpoint that sends back what it hears.
func (c *fakeCarrier) echo(t *testing.T) []byte {
	port := 30000 + 2*int(c.rtpPort.Add(1))
	conn, err := c.network.ListenPacket(context.Background(), "udp", &net.UDPAddr{Port: port})
	if err != nil {
		t.Error(err)
		return nil
	}
	t.Cleanup(func() { _ = conn.Close() })
	go func() {
		buffer := make([]byte, 2048)
		for {
			n, peer, readErr := conn.ReadFrom(buffer)
			if readErr != nil {
				return
			}
			if packet, ok := voicemedia.ParseRTP(buffer[:n]); ok && loud(voicemedia.DecodeG711(packet.Payload, true)) {
				c.heard.Add(1)
			}
			_, _ = conn.WriteTo(buffer[:n], peer)
		}
	}()
	return []byte(fmt.Sprintf("v=0\r\no=- 1 1 IN IP4 %[1]s\r\ns=-\r\nc=IN IP4 %[1]s\r\nt=0 0\r\nm=audio %[2]d RTP/AVP 8\r\na=rtpmap:8 PCMA/8000\r\n", carrierIP, port))
}

// ring sends an incoming call down the UE's registered connection.
func (c *fakeCarrier) ring(t *testing.T, caller string) (*sipgo.DialogClientSession, <-chan error) {
	t.Helper()
	req := sip.NewRequest(sip.INVITE, sip.Uri{Scheme: "sip", User: "ue", Host: ueIP.String()})
	req.SetTransport("TCP")
	req.SetDestination(*c.conn.Load())
	from := sip.FromHeader{Address: sip.Uri{Scheme: "sip", User: caller, Host: "ims.example.test"}, Params: sip.NewParams()}
	from.Params.Add("tag", "carrier")
	req.AppendHeader(&from)
	req.AppendHeader(sip.NewHeader("Content-Type", "application/sdp"))
	req.SetBody(c.echo(t))
	dialogs := &sipgo.DialogUA{Client: c.client, ContactHDR: sip.ContactHeader{Address: sip.Uri{Scheme: "sip", User: "carrier", Host: carrierIP.String(), Port: 5060}}, RewriteContact: true}
	dialog, err := dialogs.WriteInvite(context.Background(), req)
	if err != nil {
		t.Fatal(err)
	}
	result := make(chan error, 1)
	go func() { result <- dialog.WaitAnswer(context.Background(), sipgo.AnswerOptions{}) }()
	return dialog, result
}

// startBridgedEngine is Engine.serve without the SIM and the tunnel: the IMS
// service, audio sockets, status events and SIP bridge are the real ones.
func startBridgedEngine(t *testing.T, c *fakeCarrier, cfg sipbridge.Config) (*Engine, *fakeHost) {
	t.Helper()
	ctx, cancel := context.WithCancel(context.Background())
	template := policy.DefaultIMSRegisterTemplate()
	template.SecAgreeMode, template.StrictSecurityServerOffer, template.AllowPlainIMS = "disabled", false, true
	service, err := imscore.StartSessionIMSCore(ctx, imscore.IMSConfig{Enabled: true, PCSCF: c.addr, Registrar: c.addr, Domain: "ims.example.test", Realm: "ims.example.test", IMPI: "ue@ims.example.test", IMPU: "sip:ue@ims.example.test", IMSRegisterTemplate: template, LocalAddr: ueIP.String(), Transport: "tcp"}, c.ue,
		imscore.StartSessionInput{LocalIP: ueIP, RegistrarCandidates: []string{c.addr}, AKA: noAKA{}, DisableAMR: true, MCC: "001", MNC: "01"})
	if err != nil {
		cancel()
		t.Fatal(err)
	}
	cfg, err = cfg.Normalize()
	if err != nil {
		t.Fatal(err)
	}
	host := &fakeHost{events: make(chan string, 1024)}
	engine := NewEngine(host)
	run := &runningSession{ctx: ctx, cancel: cancel, done: make(chan struct{}), service: service}
	run.bridge = sipbridge.New(cfg, &bridgeLine{engine: engine, run: run}, func() { engine.bridgeChanged(run) })
	engine.mu.Lock()
	engine.run, engine.phase = run, "ready"
	engine.mu.Unlock()
	stopped := make(chan struct{})
	go func() { defer close(stopped); run.bridge.Run(ctx) }()
	go func() { // the status ticker of connectCycle
		for ctx.Err() == nil {
			call := service.CallStatus()
			engine.syncAudio(call)
			run.bridge.Observe(bridgeCall(call))
			time.Sleep(50 * time.Millisecond)
		}
	}()
	t.Cleanup(func() {
		cancel()
		<-stopped
		closeCtx, done := context.WithTimeout(context.Background(), 4*time.Second)
		defer done()
		_ = service.Close(closeCtx)
	})
	return engine, host
}

func eventually(t *testing.T, what string, check func() bool) {
	t.Helper()
	for deadline := time.Now().Add(10 * time.Second); time.Now().Before(deadline); time.Sleep(20 * time.Millisecond) {
		if check() {
			return
		}
	}
	t.Fatalf("timed out waiting for: %s", what)
}

func bridgedStatus(e *Engine) (state string, bridged bool, sipState string) {
	var status struct {
		Bridged bool `json:"bridged"`
		Call    struct {
			State string `json:"state"`
		} `json:"call"`
		SIP sipbridge.Status `json:"sip"`
	}
	_ = json.Unmarshal([]byte(e.Status()), &status)
	return status.Call.State, status.Bridged, status.SIP.State
}

// openRegistrar is a SIP server without authentication that answers calls.
type openRegistrar struct {
	addr    string
	contact chan sip.Uri
	rang    chan *sip.Request
	ended   chan struct{}
	dialogs *sipgo.DialogClientCache
}

func newOpenRegistrar(t *testing.T, media *net.UDPConn) *openRegistrar {
	t.Helper()
	ua, _ := sipgo.NewUA(sipgo.WithUserAgentHostname("127.0.0.1"))
	server, _ := sipgo.NewServer(ua)
	conn, err := net.ListenPacket("udp4", "127.0.0.1:0")
	if err != nil {
		t.Fatal(err)
	}
	r := &openRegistrar{addr: conn.LocalAddr().String(), contact: make(chan sip.Uri, 4), rang: make(chan *sip.Request, 4), ended: make(chan struct{}, 4)}
	ok := func(req *sip.Request, tx sip.ServerTransaction) {
		_ = tx.Respond(sip.NewResponseFromRequest(req, 200, "OK", nil))
	}
	server.OnRegister(func(req *sip.Request, tx sip.ServerTransaction) {
		ok(req, tx)
		if req.GetHeader("Expires").Value() != "0" {
			r.contact <- req.Contact().Address
		}
	})
	server.OnOptions(ok)
	server.OnAck(func(*sip.Request, sip.ServerTransaction) {})
	server.OnBye(func(req *sip.Request, tx sip.ServerTransaction) { ok(req, tx); r.ended <- struct{}{} })
	contact := sip.ContactHeader{Address: sip.Uri{Scheme: "sip", User: "pbx", Host: "127.0.0.1", Port: conn.LocalAddr().(*net.UDPAddr).Port}}
	server.OnInvite(func(req *sip.Request, tx sip.ServerTransaction) {
		r.rang <- req
		res := sip.NewSDPResponseFromRequest(req, rtpSDP(media))
		res.AppendHeader(&contact)
		_ = tx.Respond(res)
	})
	go func() { _ = server.ServeUDP(conn) }()
	client, _ := sipgo.NewClient(ua, sipgo.WithClientConnectionAddr(r.addr))
	r.dialogs = sipgo.NewDialogClientCache(client, contact)
	t.Cleanup(func() { _ = ua.Close() })
	return r
}

func rtpSDP(conn *net.UDPConn) []byte {
	return []byte(fmt.Sprintf("v=0\r\no=- 1 1 IN IP4 127.0.0.1\r\ns=-\r\nc=IN IP4 127.0.0.1\r\nt=0 0\r\nm=audio %d RTP/AVP 0 101\r\na=rtpmap:0 PCMU/8000\r\na=rtpmap:101 telephone-event/8000\r\n", conn.LocalAddr().(*net.UDPAddr).Port))
}

func rtpSocket(t *testing.T) *net.UDPConn {
	t.Helper()
	conn, err := net.ListenUDP("udp4", &net.UDPAddr{IP: net.IPv4(127, 0, 0, 1)})
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = conn.Close() })
	return conn
}

// loud tells speech or a tone from the bridge's silence fill.
func loud(pcm []byte) bool {
	for i := 0; i+1 < len(pcm); i += 2 {
		if sample := int16(binary.LittleEndian.Uint16(pcm[i:])); sample > 2000 || sample < -2000 {
			return true
		}
	}
	return false
}

// roundTrip talks mu-law into conn and waits for the carrier's echo of it.
func roundTrip(t *testing.T, conn *net.UDPConn, sdp []byte) {
	t.Helper()
	var port int
	for _, line := range strings.Split(string(sdp), "\r\n") {
		_, _ = fmt.Sscanf(line, "m=audio %d", &port)
	}
	remote := &net.UDPAddr{IP: net.IPv4(127, 0, 0, 1), Port: port}
	tone := make([]byte, 320)
	for i := 0; i < 160; i++ {
		binary.LittleEndian.PutUint16(tone[i*2:], uint16(int16(6000-12000*(i/4%2))))
	}
	speech := voicemedia.EncodeG711(tone, false)
	buffer := make([]byte, 2048)
	for sequence := 0; sequence < 300; sequence++ {
		packet := make([]byte, 12)
		packet[0], packet[1] = 0x80, 0
		binary.BigEndian.PutUint16(packet[2:], uint16(sequence))
		binary.BigEndian.PutUint32(packet[4:], uint32(sequence*160))
		_, _ = conn.WriteToUDP(append(packet, speech...), remote)
		_ = conn.SetReadDeadline(time.Now().Add(20 * time.Millisecond))
		n, _, err := conn.ReadFromUDP(buffer)
		if err != nil {
			continue
		}
		if heard, ok := voicemedia.ParseRTP(buffer[:n]); ok && heard.PayloadType == 0 {
			if loud(voicemedia.DecodeG711(heard.Payload, false)) {
				return
			}
		}
	}
	t.Fatal("no audio made the round trip through the carrier leg")
}

func TestSIPServerCallsOutThroughTheCarrier(t *testing.T) {
	c, media := newFakeCarrier(t), rtpSocket(t)
	r := newOpenRegistrar(t, media)
	engine, _ := startBridgedEngine(t, c, sipbridge.Config{Enabled: true, Server: r.addr, Username: "gateway", AllowOutgoing: true})
	target := <-r.contact
	eventually(t, "SIP registration", func() bool { _, _, state := bridgedStatus(engine); return state == "registered" })

	target.User = "+447700900123"
	req := sip.NewRequest(sip.INVITE, target)
	req.SetTransport("UDP")
	req.AppendHeader(sip.NewHeader("Content-Type", "application/sdp"))
	req.SetBody(rtpSDP(media))
	dialog, err := r.dialogs.WriteInvite(context.Background(), req)
	if err != nil {
		t.Fatal(err)
	}
	if err := dialog.WaitAnswer(context.Background(), sipgo.AnswerOptions{}); err != nil {
		t.Fatal(err)
	}
	_ = dialog.Ack(context.Background())
	if number := <-c.dialled; !strings.Contains(number, "+447700900123") {
		t.Fatalf("carrier was asked for %q", number)
	}
	if state, bridged, _ := bridgedStatus(engine); state != "active" || !bridged {
		t.Fatalf("status: %s bridged=%v", state, bridged)
	}
	roundTrip(t, media, dialog.InviteResponse.Body())
	// The phone's own microphone and speaker stay out of a bridged call.
	if err := engine.WritePCM(make([]byte, 320)); err != nil {
		t.Fatal(err)
	}
	if frame := engine.ReadPCM(); frame != nil {
		t.Fatal("bridged audio leaked to the host speaker")
	}
	if err := dialog.Bye(context.Background()); err != nil {
		t.Fatal(err)
	}
	select {
	case <-c.ended:
	case <-time.After(5 * time.Second):
		t.Fatal("the carrier call outlived the SIP call")
	}
	eventually(t, "release", func() bool { state, bridged, _ := bridgedStatus(engine); return state == "ended" && !bridged })
}

func TestCarrierCallRingsTheSIPServer(t *testing.T) {
	c, media := newFakeCarrier(t), rtpSocket(t)
	r := newOpenRegistrar(t, media)
	engine, _ := startBridgedEngine(t, c, sipbridge.Config{Enabled: true, Server: r.addr, Username: "gateway", ForwardTo: "100"})
	<-r.contact
	eventually(t, "SIP registration", func() bool { _, _, state := bridgedStatus(engine); return state == "registered" })
	dialog, result := c.ring(t, "+447700900456")
	invite := <-r.rang
	if invite.Recipient.User != "100" || invite.From().DisplayName != "+447700900456" {
		t.Fatalf("rang %q as %q", invite.Recipient.User, invite.From().DisplayName)
	}
	select {
	case err := <-result:
		if err != nil {
			t.Fatal(err)
		}
	case <-time.After(5 * time.Second):
		t.Fatal("the carrier call was not answered")
	}
	_ = dialog.Ack(context.Background())
	eventually(t, "bridged call", func() bool { state, bridged, _ := bridgedStatus(engine); return state == "active" && bridged })
	if _, err := engine.Command(`{"action":"answer"}`); err == nil {
		t.Fatal("the app answered a call that the SIP side already has")
	}
	roundTrip(t, media, invite.Body())
	if err := dialog.Bye(context.Background()); err != nil {
		t.Fatal(err)
	}
	select {
	case <-r.ended:
	case <-time.After(5 * time.Second):
		t.Fatal("the SIP call outlived the carrier call")
	}
}

// TestAsteriskInterop runs against a real Asterisk, configured as described in
// docs/sip-bridge.md. It is skipped unless SIP_BRIDGE_ASTERISK names it.
func TestAsteriskInterop(t *testing.T) {
	server := os.Getenv("SIP_BRIDGE_ASTERISK")
	if server == "" {
		t.Skip("set SIP_BRIDGE_ASTERISK=host:port")
	}
	c := newFakeCarrier(t)
	engine, _ := startBridgedEngine(t, c, sipbridge.Config{Enabled: true, Server: server, Transport: os.Getenv("SIP_BRIDGE_TRANSPORT"), Username: "gateway", Password: "bridge-secret", ForwardTo: "100", AllowOutgoing: true})
	eventually(t, "SIP registration", func() bool { _, _, state := bridgedStatus(engine); return state == "registered" })
	fmt.Println("READY outgoing")
	select {
	case number := <-c.dialled:
		if !strings.Contains(number, "+447700900123") {
			t.Fatalf("dialled %q", number)
		}
	case <-time.After(20 * time.Second):
		t.Fatal("Asterisk placed no call")
	}
	eventually(t, "carrier audio", func() bool { return c.heard.Load() > 50 })
	<-c.ended
	eventually(t, "release", func() bool { _, bridged, _ := bridgedStatus(engine); return !bridged })

	before := c.heard.Load()
	dialog, result := c.ring(t, "+447700900456")
	if err := <-result; err != nil {
		t.Fatal(err)
	}
	_ = dialog.Ack(context.Background())
	eventually(t, "bridged incoming call", func() bool { state, bridged, _ := bridgedStatus(engine); return state == "active" && bridged })
	eventually(t, "carrier audio", func() bool { return c.heard.Load() > before+50 })
	if err := dialog.Bye(context.Background()); err != nil {
		t.Fatal(err)
	}
	eventually(t, "release", func() bool { _, bridged, _ := bridgedStatus(engine); return !bridged })
}

func TestStatusPublisherHoldsBackMediaCounters(t *testing.T) {
	var publisher statusPublisher
	now := time.Unix(1000, 0)
	events := 0
	call := imscore.CallState{State: "active", CallID: "1"}
	for tick := 0; tick < 240; tick++ { // one minute at 250 ms
		call.RTPTransmitted, call.RTPReceived = uint64(tick*12), uint64(tick*12)
		if _, ok := publisher.next(map[string]any{"call": call}, now); ok {
			events++
		}
		now = now.Add(250 * time.Millisecond)
	}
	if events != 12 {
		t.Fatalf("%d events in a minute of steady call, want one every 5 s", events)
	}
	call.State = "ended"
	event, ok := publisher.next(map[string]any{"call": call}, now)
	if !ok || !strings.Contains(event, `"rtp_received":2868`) {
		t.Fatal("a state change must be published at once with full counters")
	}
	if _, ok := publisher.next(map[string]any{"call": call}, now.Add(time.Hour)); ok {
		t.Fatal("an unchanged status was published again")
	}
}

func TestReadPCMSleepsUntilACallOpensAudio(t *testing.T) {
	engine := NewEngine(&fakeHost{})
	started := time.Now()
	if engine.ReadPCM() != nil || time.Since(started) < 400*time.Millisecond {
		t.Fatal("an idle session must not poll for audio")
	}
	peer := rtpSocket(t)
	woken := make(chan time.Duration, 1)
	go func() { begin := time.Now(); engine.ReadPCM(); woken <- time.Since(begin) }()
	time.Sleep(50 * time.Millisecond)
	engine.syncAudio(imscore.CallState{AudioPort: peer.LocalAddr().(*net.UDPAddr).Port, AudioToken: "token"})
	if waited := <-woken; waited > 300*time.Millisecond {
		t.Fatalf("a new call waited %v for its audio reader", waited)
	}
	buffer := make([]byte, 1024)
	n, address, err := peer.ReadFromUDP(buffer)
	if err != nil || !bytes.HasPrefix(buffer[:n], []byte("token\x00")) {
		t.Fatal("audio socket did not announce itself")
	}
	_, _ = peer.WriteToUDP(append([]byte("token\x00"), make([]byte, 320)...), address)
	if frame := engine.ReadPCM(); len(frame) != 320 {
		t.Fatal("no frame after the call opened audio")
	}
	engine.syncAudio(imscore.CallState{})
	engine.syncAudio(imscore.CallState{AudioPort: 9, AudioToken: "next"}) // a second call must not panic
}
