package sipbridge

import (
	"context"
	"crypto/tls"
	"errors"
	"strings"
	"sync"
	"sync/atomic"
	"time"

	"github.com/emiago/sipgo"
	"github.com/emiago/sipgo/sip"
)

// Call is a snapshot of the carrier leg.
type Call struct {
	ID         string
	State      string
	Direction  string
	Peer       string
	MediaReady bool
	RejectCode int // SIP status the carrier refused the call with, or 0
}

func (c Call) over() bool {
	switch c.State {
	case "idle", "ended", "failed", "unavailable":
		return true
	}
	return false
}

// Line is the SIM's VoWiFi line. It carries one call at a time.
type Line interface {
	Ready() bool
	Dial(ctx context.Context, number string) error
	Answer(ctx context.Context) error
	Reject() error
	Hangup(ctx context.Context) error
	DTMF(ctx context.Context, digit string) error
	Call() Call
	WritePCM(frame []byte) error
	// ReadPCM waits a bounded time for one 20 ms frame and may return nil.
	ReadPCM() []byte
}

// Status is what the app shows about the SIP side.
type Status struct {
	State string `json:"state"` // connecting, registered or failed
	Error string `json:"error,omitempty"`
}

// Bridge joins one SIP account to one Line.
type Bridge struct {
	cfg     Config
	line    Line
	changed func()
	tls     *tls.Config // test override

	mu      sync.Mutex
	status  Status
	account *account
	session *session
	offered string // carrier Call-ID already sent to the SIP server
}

const (
	pollInterval = 50 * time.Millisecond
	// deadPeerAfter ends a bridged call once the SIP server stopped answering
	// and its audio stopped too, so a lost PBX cannot hold a billed call open.
	deadPeerAfter = 20 * time.Second
)

// New returns a bridge for a validated Config. changed is called, without
// locks held, whenever Status or Owns may have changed.
func New(cfg Config, line Line, changed func()) *Bridge {
	return &Bridge{cfg: cfg, line: line, changed: changed, status: Status{State: "connecting"}}
}

func (b *Bridge) Status() Status {
	b.mu.Lock()
	defer b.mu.Unlock()
	return b.status
}

// Owns reports whether the current carrier call's audio belongs to the SIP
// side. A call that still rings in both places is not owned yet.
func (b *Bridge) Owns() bool {
	b.mu.Lock()
	defer b.mu.Unlock()
	return b.session != nil && b.session.owns
}

func (b *Bridge) setStatus(state string, err error) {
	b.mu.Lock()
	b.status = Status{State: state}
	if err != nil {
		b.status.Error = err.Error()
	}
	b.mu.Unlock()
	b.changed()
}

// Run keeps the account registered until ctx ends or the server refuses the
// credentials. It returns after any bridged call has been torn down.
func (b *Bridge) Run(ctx context.Context) {
	for failures := 0; ctx.Err() == nil; {
		registered, err := b.runAccount(ctx)
		if ctx.Err() != nil {
			return
		}
		if registered {
			failures = 0
		}
		b.setStatus("failed", err)
		if errors.Is(err, errCredentials) {
			return
		}
		delay := min(2*time.Second<<min(failures, 5), time.Minute)
		failures++
		select {
		case <-ctx.Done():
			return
		case <-time.After(delay):
		}
	}
}

func (b *Bridge) runAccount(parent context.Context) (registered bool, err error) {
	ctx, cancel := context.WithCancel(parent)
	defer cancel()
	a, err := openAccount(ctx, b.cfg, b.tls, requestHandlers{
		invite: func(a *account, req *sip.Request, tx sip.ServerTransaction) {
			b.fromSIP(ctx, a, req, tx)
		},
		inDialog: b.inDialog,
	})
	if err != nil {
		return false, err
	}
	defer a.Close()
	a.ctx = ctx
	granted, err := a.register(ctx, registerExpiry)
	if err != nil {
		return false, err
	}
	b.mu.Lock()
	b.account = a
	b.mu.Unlock()
	b.setStatus("registered", nil)
	err = a.maintain(ctx, granted, func() bool {
		b.mu.Lock()
		defer b.mu.Unlock()
		return b.session != nil && b.session.media != nil && b.session.media.IdleFor() < deadPeerAfter
	})
	b.mu.Lock()
	b.account = nil
	s := b.session
	b.mu.Unlock()
	cancel()
	if s != nil {
		// Both legs need the connection for their BYE.
		select {
		case <-s.done:
		case <-time.After(5 * time.Second):
		}
	}
	if parent.Err() != nil {
		a.unregister()
	}
	return true, err
}

// session is one bridged (or still ringing) call.
type session struct {
	media  *mediaSession
	owns   bool // guarded by Bridge.mu
	callID string
	server *sipgo.DialogServerSession
	client *sipgo.DialogClientSession
	info   func(*sip.Request)
	done   chan struct{}

	open     atomic.Bool // carrier leg is answered: pass audio towards it
	lastPCM  atomic.Int64
	digits   chan string
	pumping  sync.Once
	stopPump context.CancelFunc
	pumps    sync.WaitGroup
}

// begin claims the bridge's only call slot.
func (b *Bridge) begin(a *account, owns bool) *session {
	s := &session{owns: owns, done: make(chan struct{}), digits: make(chan string, 32)}
	b.mu.Lock()
	if b.session != nil {
		b.mu.Unlock()
		return nil
	}
	b.session = s
	b.mu.Unlock()
	media, err := newMediaSession(a.local.Addr(), a.dest.Addr(), func(pcm []byte) {
		if s.open.Load() {
			s.lastPCM.Store(time.Now().UnixNano())
			_ = b.line.WritePCM(pcm)
		}
	}, func(digit string) {
		select {
		case s.digits <- digit:
		default:
		}
	})
	if err != nil {
		b.end(s)
		return nil
	}
	b.mu.Lock()
	s.media = media
	b.mu.Unlock()
	return s
}

func (b *Bridge) end(s *session) {
	if s.stopPump != nil {
		s.stopPump()
	}
	if s.media != nil {
		s.media.Close()
	}
	s.pumps.Wait()
	b.mu.Lock()
	if b.session == s {
		b.session = nil
	}
	b.mu.Unlock()
	close(s.done)
	b.changed()
}

func (b *Bridge) setOwns(s *session, owns bool) {
	b.mu.Lock()
	s.owns = owns
	b.mu.Unlock()
	b.changed()
}

// pump starts moving audio and key presses between the legs.
func (b *Bridge) pump(s *session) {
	s.pumping.Do(func() {
		ctx, cancel := context.WithCancel(context.Background())
		s.stopPump = cancel
		s.media.Start()
		s.pumps.Add(3)
		go func() {
			defer s.pumps.Done()
			for ctx.Err() == nil {
				if frame := b.line.ReadPCM(); len(frame) == pcmFrameBytes {
					_ = s.media.WritePCM(frame)
				}
			}
		}()
		go func() {
			defer s.pumps.Done()
			for {
				select {
				case <-ctx.Done():
					return
				case digit := <-s.digits:
					if s.open.Load() {
						_ = b.line.DTMF(ctx, digit)
					}
				}
			}
		}()
		go func() {
			// Carriers drop a call whose uplink goes quiet. Fill in silence
			// while the SIP side is muted, on hold or not sending.
			defer s.pumps.Done()
			ticker := time.NewTicker(20 * time.Millisecond)
			defer ticker.Stop()
			silence := make([]byte, pcmFrameBytes)
			for {
				select {
				case <-ctx.Done():
					return
				case <-ticker.C:
					if s.open.Load() && time.Since(time.Unix(0, s.lastPCM.Load())) > 200*time.Millisecond {
						_ = b.line.WritePCM(silence)
					}
				}
			}
		}()
	})
}

// abandoned reports that the SIP server vanished in the middle of a call.
func (s *session) abandoned(a *account) bool {
	return !a.healthy.Load() && s.media.IdleFor() > deadPeerAfter
}

func (b *Bridge) hangupLine() {
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	_ = b.line.Hangup(ctx)
}

func sdpHeader() sip.Header { return sip.NewHeader("Content-Type", "application/sdp") }

// fromSIP places a carrier call for an INVITE from the SIP server.
func (b *Bridge) fromSIP(ctx context.Context, a *account, req *sip.Request, tx sip.ServerTransaction) {
	dialog, err := a.dialogs.Load().ReadInvite(req, tx)
	if err != nil {
		_ = tx.Respond(sip.NewResponseFromRequest(req, 400, "Bad Request", nil))
		return
	}
	defer dialog.Close()
	if !b.cfg.AllowOutgoing {
		_ = dialog.Respond(403, "Outgoing Calls Disabled", nil)
		return
	}
	number, ok := b.dialledNumber(req)
	if !ok {
		_ = dialog.Respond(484, "Address Incomplete", nil)
		return
	}
	if !b.line.Ready() {
		// 503 lets a PBX fail over to another trunk.
		_ = dialog.Respond(503, "Wi-Fi Calling Not Ready", nil)
		return
	}
	s := b.begin(a, true)
	if s == nil {
		_ = dialog.Respond(486, "Busy Here", nil)
		return
	}
	defer b.end(s)
	if err := s.media.SetRemote(req.Body()); err != nil {
		_ = dialog.Respond(488, "Not Acceptable Here", nil)
		return
	}
	b.mu.Lock()
	s.server, s.callID = dialog, callIDOf(req)
	b.mu.Unlock()
	_ = dialog.Respond(100, "Trying", nil)
	if err := b.line.Dial(ctx, number); err != nil {
		if !b.line.Call().over() {
			_ = dialog.Respond(486, "Busy Here", nil)
		} else {
			_ = dialog.Respond(503, "Service Unavailable", nil)
		}
		return
	}
	b.changed()
	ticker := time.NewTicker(pollInterval)
	defer ticker.Stop()
	ringing, early, answered := false, false, false
	answer := make(chan error, 1)
	for {
		select {
		case <-ctx.Done():
			b.hangupLine()
			b.finishServer(dialog, answered, 503, "Service Unavailable")
			return
		case <-dialog.Context().Done(): // CANCEL or BYE
			b.hangupLine()
			return
		case err := <-answer:
			if err != nil {
				b.hangupLine()
				b.finishServer(dialog, true, 0, "")
				return
			}
		case <-ticker.C:
			call := b.line.Call()
			switch {
			case call.over():
				code, reason := sipFailure(call)
				b.finishServer(dialog, answered, code, reason)
				return
			case call.State == "active" && !answered:
				answered = true
				s.open.Store(true)
				b.pump(s)
				// The answer returns only after the ACK, so it cannot run on
				// the loop that watches the carrier leg.
				go func() { answer <- dialog.RespondSDP(s.media.SDP()) }()
			case call.State == "early" && call.MediaReady && !early:
				early, ringing = true, true
				b.pump(s)
				_ = dialog.Respond(183, "Session Progress", s.media.SDP(), sdpHeader())
			case call.State == "early" && !ringing:
				ringing = true
				_ = dialog.Respond(180, "Ringing", nil)
			case answered && s.abandoned(a):
				b.hangupLine()
				b.finishServer(dialog, true, 0, "")
				return
			}
		}
	}
}

func (b *Bridge) finishServer(dialog *sipgo.DialogServerSession, answered bool, code int, reason string) {
	if !answered {
		_ = dialog.Respond(code, reason, nil)
		return
	}
	ctx, cancel := context.WithTimeout(context.Background(), 4*time.Second)
	defer cancel()
	_ = dialog.Bye(ctx)
}

// dialledNumber takes the number from the Request-URI. A PBX that calls the
// registered contact unchanged puts the account name there and the dialled
// number in To.
func (b *Bridge) dialledNumber(req *sip.Request) (string, bool) {
	candidates := []string{req.Recipient.User}
	if to := req.To(); to != nil {
		candidates = append(candidates, to.Address.User)
	}
	for _, user := range candidates {
		if user == b.cfg.Username {
			continue
		}
		if number, ok := dialableNumber(user); ok {
			return number, true
		}
	}
	return "", false
}

// sipFailure translates how the carrier ended an unanswered call.
func sipFailure(call Call) (int, string) {
	switch code := call.RejectCode; {
	case code == 486 || code == 600:
		return 486, "Busy Here"
	case code == 603:
		return 603, "Decline"
	case code == 404 || code == 484 || code == 604:
		return 404, "Not Found"
	case code == 408 || code == 480 || code == 487:
		return 480, "Temporarily Unavailable"
	case code >= 400:
		return 503, "Service Unavailable"
	}
	return 480, "Temporarily Unavailable"
}

// Observe offers a new incoming carrier call to the SIP server. It never
// blocks and may be called with every status snapshot.
func (b *Bridge) Observe(call Call) {
	if b.cfg.ForwardTo == "" || call.State != "incoming" || call.ID == "" {
		return
	}
	b.mu.Lock()
	a := b.account
	if a == nil || b.session != nil || b.offered == call.ID {
		b.mu.Unlock()
		return
	}
	b.offered = call.ID
	b.mu.Unlock()
	go b.fromCarrier(a.ctx, a, call)
}

// fromCarrier rings the configured extension. The app keeps ringing too;
// whichever answers first gets the call.
func (b *Bridge) fromCarrier(ctx context.Context, a *account, incoming Call) {
	s := b.begin(a, false)
	if s == nil {
		return
	}
	defer b.end(s)
	ringCtx, stopRinging := context.WithCancel(ctx)
	defer stopRinging()
	dialog, err := a.invite(ringCtx, b.cfg.ForwardTo, incoming.Peer, s.media.SDP())
	if err != nil {
		return
	}
	defer dialog.Close()
	b.mu.Lock()
	s.client, s.callID = dialog, callIDOf(dialog.InviteRequest)
	b.mu.Unlock()
	result := make(chan error, 1)
	go func() {
		result <- dialog.WaitAnswer(ringCtx, sipgo.AnswerOptions{Username: a.cfg.AuthUser, Password: a.cfg.Password})
	}()
	bye := func() {
		byeCtx, cancel := context.WithTimeout(context.Background(), 4*time.Second)
		defer cancel()
		_ = dialog.Bye(byeCtx)
	}
	ticker := time.NewTicker(pollInterval)
	defer ticker.Stop()

	for ringing := true; ringing; {
		select {
		case err = <-result:
			ringing = false
		case <-ticker.C:
			if call := b.line.Call(); call.ID == incoming.ID && call.State == "incoming" {
				continue
			}
			// Answered in the app, or the caller gave up.
			stopRinging()
			select {
			case err = <-result:
			case <-time.After(5 * time.Second):
				return
			}
			if err == nil { // the SIP side answered at the same moment
				_ = dialog.Ack(context.Background())
				bye()
			}
			return
		}
	}
	if err != nil {
		var refused *sipgo.ErrDialogResponse
		if errors.As(err, &refused) {
			switch refused.Res.StatusCode {
			case 486, 600, 603: // a person declined it
				_ = b.line.Reject()
			}
		}
		return // otherwise the app keeps ringing
	}
	if err := dialog.Ack(ctx); err != nil {
		return
	}
	if err := s.media.SetRemote(dialog.InviteResponse.Body()); err != nil {
		bye()
		return
	}
	b.setOwns(s, true)
	if err := b.line.Answer(ctx); err != nil {
		b.setOwns(s, false)
		bye()
		return
	}
	b.changed()
	for {
		select {
		case <-ctx.Done():
			b.hangupLine()
			bye()
			return
		case <-dialog.Context().Done():
			b.hangupLine()
			return
		case <-ticker.C:
			call := b.line.Call()
			switch {
			case call.over() || call.ID != incoming.ID:
				bye()
				return
			case call.State == "active":
				s.open.Store(true)
				b.pump(s)
				if s.abandoned(a) {
					b.hangupLine()
					bye()
					return
				}
			}
		}
	}
}

func callIDOf(req *sip.Request) string {
	if id := req.CallID(); id != nil {
		return string(*id)
	}
	return ""
}

// inDialog handles requests that belong to the current call.
func (b *Bridge) inDialog(req *sip.Request, tx sip.ServerTransaction) {
	b.mu.Lock()
	s := b.session
	if s != nil && (s.callID == "" || s.callID != callIDOf(req)) {
		s = nil
	}
	var server *sipgo.DialogServerSession
	var client *sipgo.DialogClientSession
	if s != nil {
		server, client = s.server, s.client
	}
	b.mu.Unlock()
	if req.IsAck() {
		if server != nil {
			_ = server.ReadAck(req, tx)
		}
		return
	}
	if s == nil {
		_ = tx.Respond(sip.NewResponseFromRequest(req, 481, "Call/Transaction Does Not Exist", nil))
		return
	}
	switch req.Method {
	case sip.BYE:
		if server != nil {
			_ = server.ReadBye(req, tx)
		} else {
			_ = client.ReadBye(req, tx)
		}
	case sip.INVITE, sip.UPDATE:
		// Hold, resume, media redirection and session-timer refreshes.
		if len(req.Body()) == 0 && req.Method == sip.UPDATE {
			_ = tx.Respond(sip.NewResponseFromRequest(req, 200, "OK", nil))
			return
		}
		if len(req.Body()) > 0 {
			if err := s.media.SetRemote(req.Body()); err != nil {
				_ = tx.Respond(sip.NewResponseFromRequest(req, 488, "Not Acceptable Here", nil))
				return
			}
		}
		res := sip.NewSDPResponseFromRequest(req, s.media.SDP())
		b.mu.Lock()
		a := b.account
		b.mu.Unlock()
		if a != nil {
			contact := a.dialogs.Load().ContactHDR
			res.AppendHeader(&contact)
		}
		_ = tx.Respond(res)
	case sip.INFO:
		if digit, ok := infoDigit(req); ok {
			select {
			case s.digits <- digit:
			default:
			}
		}
		_ = tx.Respond(sip.NewResponseFromRequest(req, 200, "OK", nil))
	}
}

// infoDigit reads a key press sent as application/dtmf-relay or
// application/dtmf.
func infoDigit(req *sip.Request) (string, bool) {
	header := req.ContentType()
	if header == nil {
		return "", false
	}
	body := strings.TrimSpace(string(req.Body()))
	switch contentType := strings.ToLower(strings.TrimSpace(strings.SplitN(header.Value(), ";", 2)[0])); contentType {
	case "application/dtmf":
	case "application/dtmf-relay":
		signal := ""
		for _, line := range strings.Split(body, "\n") {
			if key, value, ok := strings.Cut(line, "="); ok && strings.EqualFold(strings.TrimSpace(key), "signal") {
				signal = strings.TrimSpace(value)
			}
		}
		body = signal
	default:
		return "", false
	}
	switch body {
	case "10":
		body = "*"
	case "11":
		body = "#"
	}
	if len(body) != 1 || !strings.Contains("0123456789*#", body) {
		return "", false
	}
	return body, true
}
