package sipbridge

import (
	"context"
	"crypto/tls"
	"errors"
	"fmt"
	"log/slog"
	"net"
	"net/netip"
	"strconv"
	"strings"
	"sync/atomic"
	"time"

	"github.com/emiago/sipgo"
	"github.com/emiago/sipgo/sip"
	"github.com/google/uuid"
)

const (
	registerExpiry    = 300 * time.Second
	keepaliveInterval = 25 * time.Second
	requestTimeout    = 10 * time.Second
	userAgent         = "NekokoLPA"
)

// errCredentials is terminal: repeating a refused password gets the user's
// address banned by the server.
var errCredentials = errors.New("The SIP server refused the user name or password")

func init() {
	// sipgo logs unparsable packets in full. They can hold phone numbers.
	sip.SetDefaultLogger(slog.New(slog.DiscardHandler))
}

// account is one registered connection to the SIP server. Any transport
// failure discards it, and Bridge.Run opens a new one.
type account struct {
	cfg       Config
	ctx       context.Context // ends with this connection; set before use
	host      string
	port      int
	dest      netip.AddrPort
	trusted   map[netip.Addr]bool
	local     netip.AddrPort
	ua        *sipgo.UserAgent
	client    *sipgo.Client
	dialogs   atomic.Pointer[sipgo.DialogUA]
	contact   sip.Uri
	callID    string
	fromTag   string
	cseq      uint32
	healthy   atomic.Bool
	tlsConfig *tls.Config
}

type requestHandlers struct {
	invite   func(*account, *sip.Request, sip.ServerTransaction)
	inDialog func(*sip.Request, sip.ServerTransaction)
}

func openAccount(ctx context.Context, cfg Config, tlsConfig *tls.Config, handlers requestHandlers) (*account, error) {
	host, port, err := splitServer(cfg.Server)
	if err != nil {
		return nil, err
	}
	addresses, destPort, err := resolveServer(ctx, host, port, cfg.Transport)
	if err != nil {
		return nil, err
	}
	a := &account{
		cfg: cfg, host: host, port: port, trusted: map[netip.Addr]bool{},
		dest:   netip.AddrPortFrom(addresses[0], destPort),
		callID: uuid.NewString(), fromTag: sip.GenerateTagN(16), cseq: 1,
	}
	for _, address := range addresses {
		a.trusted[address] = true
	}
	// A connected UDP socket sends nothing; it only asks the routing table
	// which local address reaches the server.
	probe, err := net.Dial("udp", a.dest.String())
	if err != nil {
		return nil, fmt.Errorf("no route to the SIP server: %w", err)
	}
	localIP := probe.LocalAddr().(*net.UDPAddr).AddrPort().Addr().Unmap()
	_ = probe.Close()

	if tlsConfig == nil {
		tlsConfig = &tls.Config{MinVersion: tls.VersionTLS12}
	}
	tlsConfig = tlsConfig.Clone()
	tlsConfig.ServerName = host
	a.ua, err = sipgo.NewUA(sipgo.WithUserAgent(userAgent), sipgo.WithUserAgentHostname(host), sipgo.WithUserAgenTLSConfig(tlsConfig))
	if err != nil {
		return nil, err
	}
	server, err := sipgo.NewServer(a.ua)
	if err != nil {
		a.Close()
		return nil, err
	}
	a.route(server, handlers)

	if cfg.Transport == "udp" {
		// One socket for both directions keeps the server's NAT mapping valid
		// for calls it sends to us.
		conn, listenErr := net.ListenUDP("udp", net.UDPAddrFromAddrPort(netip.AddrPortFrom(localIP, 0)))
		if listenErr != nil {
			a.Close()
			return nil, listenErr
		}
		a.local = netip.AddrPortFrom(localIP, conn.LocalAddr().(*net.UDPAddr).AddrPort().Port())
		go func() { _ = server.ServeUDP(conn) }()
		for deadline := time.Now().Add(2 * time.Second); ; time.Sleep(time.Millisecond) {
			if existing, lookupErr := a.ua.TransportLayer().GetConnection("udp", a.local.String()); lookupErr == nil && existing != nil {
				break
			}
			if time.Now().After(deadline) {
				_ = conn.Close()
				a.Close()
				return nil, errors.New("the SIP socket did not open")
			}
		}
	} else {
		// The Contact must name the port before the connection exists, so
		// reserve one and dial from it.
		listener, listenErr := net.ListenTCP("tcp", net.TCPAddrFromAddrPort(netip.AddrPortFrom(localIP, 0)))
		if listenErr != nil {
			a.Close()
			return nil, listenErr
		}
		a.local = netip.AddrPortFrom(localIP, listener.Addr().(*net.TCPAddr).AddrPort().Port())
		_ = listener.Close()
	}
	a.client, err = sipgo.NewClient(a.ua, sipgo.WithClientConnectionAddr(a.local.String()), sipgo.WithClientNAT())
	if err != nil {
		a.Close()
		return nil, err
	}
	a.setContact(a.local.Addr().String(), int(a.local.Port()))
	return a, nil
}

func (a *account) Close() { _ = a.ua.Close() }

func resolveServer(ctx context.Context, host string, port int, transport string) ([]netip.Addr, uint16, error) {
	defaultPort := uint16(5060)
	if transport == "tls" {
		defaultPort = 5061
	}
	if port != 0 {
		defaultPort = uint16(port)
	}
	if ip, err := netip.ParseAddr(host); err == nil {
		return []netip.Addr{ip.Unmap()}, defaultPort, nil
	}
	lookup, cancel := context.WithTimeout(ctx, requestTimeout)
	defer cancel()
	if port == 0 {
		// RFC 3263: SRV applies only when the user gave no port.
		service, proto := "sip", transport
		if transport == "tls" {
			service, proto = "sips", "tcp"
		}
		srvCtx, srvCancel := context.WithTimeout(lookup, 3*time.Second)
		_, records, err := net.DefaultResolver.LookupSRV(srvCtx, service, proto, host)
		srvCancel()
		if err == nil {
			for _, record := range records {
				if found, lookupErr := lookupHost(lookup, record.Target); lookupErr == nil {
					return found, record.Port, nil
				}
			}
		}
	}
	found, err := lookupHost(lookup, host)
	if err != nil {
		return nil, 0, errors.New("The SIP server name could not be resolved")
	}
	return found, defaultPort, nil
}

func lookupHost(ctx context.Context, host string) ([]netip.Addr, error) {
	found, err := net.DefaultResolver.LookupNetIP(ctx, "ip", host)
	if err != nil {
		return nil, err
	}
	var v4, v6 []netip.Addr
	for _, address := range found {
		if address = address.Unmap(); address.Is4() {
			v4 = append(v4, address)
		} else {
			v6 = append(v6, address)
		}
	}
	if found = append(v4, v6...); len(found) == 0 {
		return nil, errors.New("no address")
	}
	return found, nil
}

func (a *account) setContact(host string, port int) {
	a.contact = sip.Uri{Scheme: "sip", User: a.cfg.Username, Host: host, Port: port}
	if a.cfg.Transport != "udp" {
		a.contact.UriParams = sip.NewParams()
		a.contact.UriParams.Add("transport", a.cfg.Transport)
	}
	// Dialogs keep the pointer they started with, so replacing the whole value
	// never changes the Contact of a call in progress.
	a.dialogs.Store(&sipgo.DialogUA{Client: a.client, ContactHDR: sip.ContactHeader{Address: a.contact}, RewriteContact: true})
}

// fromServer guards against toll fraud: on UDP anyone who can reach the
// socket could otherwise place calls on the user's SIM.
func (a *account) fromServer(req *sip.Request) bool {
	source, err := netip.ParseAddrPort(req.Source())
	return err == nil && a.trusted[source.Addr().Unmap()]
}

func (a *account) route(server *sipgo.Server, handlers requestHandlers) {
	guard := func(next func(*sip.Request, sip.ServerTransaction)) sipgo.RequestHandler {
		return func(req *sip.Request, tx sip.ServerTransaction) {
			if a.fromServer(req) {
				next(req, tx)
			}
			// Others get no answer, so a scan cannot tell a SIP client is here.
		}
	}
	server.OnInvite(guard(func(req *sip.Request, tx sip.ServerTransaction) {
		if to := req.To(); to != nil && to.Params.Has("tag") {
			handlers.inDialog(req, tx)
			return
		}
		handlers.invite(a, req, tx)
	}))
	for _, method := range []sip.RequestMethod{sip.ACK, sip.BYE, sip.INFO, sip.UPDATE} {
		server.OnRequest(method, guard(handlers.inDialog))
	}
	ok := guard(func(req *sip.Request, tx sip.ServerTransaction) {
		_ = tx.Respond(sip.NewResponseFromRequest(req, 200, "OK", nil))
	})
	server.OnOptions(ok)
	server.OnNotify(ok) // message-waiting notices from PBXs
	server.OnNoRoute(guard(func(req *sip.Request, tx sip.ServerTransaction) {
		_ = tx.Respond(sip.NewResponseFromRequest(req, 405, "Method Not Allowed", nil))
	}))
}

func (a *account) newRequest(method sip.RequestMethod, recipient sip.Uri) *sip.Request {
	req := sip.NewRequest(method, recipient)
	req.SetTransport(strings.ToUpper(a.cfg.Transport))
	req.SetDestination(a.dest.String())
	return req
}

// serverURI has no transport parameter: some servers hash the exact
// Request-URI in digest authentication and sipgo leaves parameters out of it.
func (a *account) serverURI(user string) sip.Uri {
	return sip.Uri{Scheme: "sip", User: user, Host: a.host, Port: a.port}
}

func (a *account) identity() sip.FromHeader {
	return sip.FromHeader{Address: sip.Uri{Scheme: "sip", User: a.cfg.Username, Host: a.host}, Params: sip.NewParams()}
}

// register binds (or with 0, removes) the contact and returns the granted
// lifetime.
func (a *account) register(ctx context.Context, expiry time.Duration) (time.Duration, error) {
	granted, public, err := a.registerOnce(ctx, expiry, nil)
	if err != nil || expiry == 0 || !public.IsValid() {
		return granted, err
	}
	// The server saw a different address than we announced: we are behind NAT.
	// Announce the public one and withdraw the private one.
	previous := a.contact
	if public.Addr().String() == previous.Host && int(public.Port()) == previous.Port {
		return granted, nil
	}
	a.setContact(public.Addr().String(), int(public.Port()))
	granted, _, err = a.registerOnce(ctx, expiry, &previous)
	return granted, err
}

func (a *account) registerOnce(ctx context.Context, expiry time.Duration, withdraw *sip.Uri) (time.Duration, netip.AddrPort, error) {
	ctx, cancel := context.WithTimeout(ctx, requestTimeout)
	defer cancel()
	var none netip.AddrPort
	for attempt := 0; ; attempt++ {
		req := a.newRequest(sip.REGISTER, a.serverURI(""))
		from := a.identity()
		to := sip.ToHeader{Address: from.Address, Params: sip.NewParams()}
		from.Params.Add("tag", a.fromTag)
		callID := sip.CallIDHeader(a.callID)
		req.AppendHeader(&from)
		req.AppendHeader(&to)
		req.AppendHeader(&callID)
		req.AppendHeader(&sip.CSeqHeader{SeqNo: a.cseq, MethodName: sip.REGISTER})
		req.AppendHeader(&sip.ContactHeader{Address: a.contact})
		if withdraw != nil {
			req.AppendHeader(sip.NewHeader("Contact", "<"+withdraw.String()+">;expires=0"))
		}
		req.AppendHeader(sip.NewHeader("Expires", strconv.Itoa(int(expiry/time.Second))))
		req.AppendHeader(sip.NewHeader("User-Agent", userAgent))
		res, err := a.client.Do(ctx, req)
		if err == nil && (res.StatusCode == 401 || res.StatusCode == 407) {
			res, err = a.client.DoDigestAuth(ctx, req, res, sipgo.DigestAuth{Username: a.cfg.AuthUser, Password: a.cfg.Password})
		}
		a.cseq = req.CSeq().SeqNo + 1
		if err != nil {
			return 0, none, describeTransportError(err)
		}
		switch {
		case res.StatusCode == 401, res.StatusCode == 403, res.StatusCode == 407:
			return 0, none, errCredentials
		case res.StatusCode == 423 && attempt == 0 && expiry > 0:
			if header := res.GetHeader("Min-Expires"); header != nil {
				if seconds, parseErr := strconv.Atoi(strings.TrimSpace(header.Value())); parseErr == nil && seconds > 0 && seconds <= 86400 {
					expiry = time.Duration(seconds) * time.Second
					continue
				}
			}
		case res.StatusCode >= 200 && res.StatusCode < 300:
			return a.grantedExpiry(res, expiry), observedAddress(res), nil
		}
		return 0, none, fmt.Errorf("SIP registration failed: %d %s", res.StatusCode, res.Reason)
	}
}

func (a *account) grantedExpiry(res *sip.Response, requested time.Duration) time.Duration {
	seconds := 0
	if header := res.GetHeader("Expires"); header != nil {
		seconds, _ = strconv.Atoi(strings.TrimSpace(header.Value()))
	}
	// The per-contact value wins, and other devices may be listed as well.
	for _, header := range res.GetHeaders("Contact") {
		contact, ok := header.(*sip.ContactHeader)
		if !ok || contact.Address.Host != a.contact.Host || contact.Address.Port != a.contact.Port {
			continue
		}
		if value, present := contact.Params.Get("expires"); present {
			if parsed, err := strconv.Atoi(value); err == nil {
				seconds = parsed
			}
		}
	}
	if seconds <= 0 || seconds > 86400 {
		return requested
	}
	return time.Duration(seconds) * time.Second
}

// observedAddress is our address as the server saw it (RFC 3581).
func observedAddress(res *sip.Response) netip.AddrPort {
	via := res.Via()
	if via == nil {
		return netip.AddrPort{}
	}
	host, port := via.Host, via.Port
	if value, ok := via.Params.Get("received"); ok && value != "" {
		host = value
	}
	if value, ok := via.Params.Get("rport"); ok && value != "" {
		if parsed, err := strconv.Atoi(value); err == nil {
			port = parsed
		}
	}
	address, err := netip.ParseAddr(strings.Trim(host, "[]"))
	if err != nil || port < 1 || port > 65535 {
		return netip.AddrPort{}
	}
	return netip.AddrPortFrom(address.Unmap(), uint16(port))
}

func describeTransportError(err error) error {
	var certificate *tls.CertificateVerificationError
	switch {
	case errors.As(err, &certificate):
		return errors.New("The SIP server's certificate is not trusted")
	case errors.Is(err, context.DeadlineExceeded), errors.Is(err, sip.ErrTransactionTimeout):
		return errors.New("The SIP server did not answer")
	case errors.Is(err, context.Canceled):
		return err
	}
	return fmt.Errorf("SIP connection failed: %w", err)
}

// ping keeps the NAT mapping open and detects a dead server. Any response,
// even an error, proves the path works.
func (a *account) ping(ctx context.Context) error {
	ctx, cancel := context.WithTimeout(ctx, requestTimeout)
	defer cancel()
	req := a.newRequest(sip.OPTIONS, a.serverURI(""))
	from := a.identity()
	from.Params.Add("tag", sip.GenerateTagN(16))
	req.AppendHeader(&from)
	req.AppendHeader(&sip.ToHeader{Address: a.serverURI(""), Params: sip.NewParams()})
	_, err := a.client.Do(ctx, req)
	return err
}

// maintain refreshes the registration until the connection is lost. While a
// call still carries audio, busy() postpones giving the connection up.
func (a *account) maintain(ctx context.Context, granted time.Duration, busy func() bool) error {
	a.healthy.Store(true)
	renewAt := time.Now().Add(renewalDelay(granted))
	ticker := time.NewTicker(keepaliveInterval)
	defer ticker.Stop()
	answersPing, failures := false, 0
	for {
		wait := time.NewTimer(time.Until(renewAt))
		var err error
		select {
		case <-ctx.Done():
			wait.Stop()
			return ctx.Err()
		case <-wait.C:
			if granted, err = a.register(ctx, registerExpiry); err == nil {
				renewAt = time.Now().Add(renewalDelay(granted))
			} else {
				renewAt = time.Now().Add(5 * time.Second)
			}
		case <-ticker.C:
			wait.Stop()
			if err = a.ping(ctx); err == nil {
				answersPing = true
			} else if !answersPing {
				err = nil // this server ignores OPTIONS; rely on REGISTER
				continue
			}
		}
		if ctx.Err() != nil {
			return ctx.Err()
		}
		if err == nil {
			failures = 0
			a.healthy.Store(true)
			continue
		}
		if errors.Is(err, errCredentials) {
			return err
		}
		a.healthy.Store(false)
		if failures++; failures >= 2 && !busy() {
			return describeTransportError(err)
		}
	}
}

func renewalDelay(granted time.Duration) time.Duration {
	return max(granted-min(granted/2, 60*time.Second), time.Second)
}

func (a *account) unregister() {
	ctx, cancel := context.WithTimeout(context.Background(), 2*time.Second)
	defer cancel()
	_, _ = a.register(ctx, 0)
}

// invite rings target on the SIP server, presenting the carrier caller's
// number the two ways PBXs read it.
func (a *account) invite(ctx context.Context, target, caller string, sdp []byte) (*sipgo.DialogClientSession, error) {
	req := a.newRequest(sip.INVITE, a.serverURI(target))
	from := a.identity()
	from.Params.Add("tag", sip.GenerateTagN(16))
	if number, ok := dialableNumber(caller); ok {
		from.DisplayName = number
		req.AppendHeader(sip.NewHeader("P-Asserted-Identity", "<sip:"+strings.ReplaceAll(number, "#", "%23")+"@"+a.identity().Address.Host+">"))
	} else {
		from.DisplayName = "Anonymous"
	}
	req.AppendHeader(&from)
	req.AppendHeader(sip.NewHeader("Content-Type", "application/sdp"))
	req.AppendHeader(sip.NewHeader("Allow", "INVITE, ACK, CANCEL, BYE, UPDATE, INFO, OPTIONS, NOTIFY"))
	req.AppendHeader(sip.NewHeader("User-Agent", userAgent))
	req.SetBody(sdp)
	return a.dialogs.Load().WriteInvite(ctx, req)
}
