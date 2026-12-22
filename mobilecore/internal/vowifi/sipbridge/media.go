package sipbridge

import (
	"crypto/rand"
	"encoding/binary"
	"errors"
	"fmt"
	"net"
	"net/netip"
	"strconv"
	"strings"
	"sync"
	"sync/atomic"
	"time"

	"proletarius.local/core/internal/vowifi/voicemedia"
)

const (
	pcmFrameBytes = 320 // 20 ms of signed 16-bit mono at 8 kHz
	payloadPCMU   = 0
	payloadPCMA   = 8
	payloadDTMF   = 101
)

var errNoCommonCodec = errors.New("the SIP peer offers neither PCMA nor PCMU over RTP/AVP")

// remoteMedia is the part of a peer's SDP this leg needs.
type remoteMedia struct {
	addr     netip.AddrPort
	codec    byte // payloadPCMA or payloadPCMU
	dtmf     int  // telephone-event payload type, or -1
	held     bool // peer stopped receiving (sendonly/inactive or 0.0.0.0)
	received bool
}

func parseSDP(body []byte) (remoteMedia, error) {
	result := remoteMedia{dtmf: -1}
	var session, media string
	var payloads []string
	port, inMedia, inAudio := 0, false, false
	direction := "sendrecv"
	codecs := map[string]string{}
	for _, raw := range strings.Split(string(body), "\n") {
		line := strings.TrimSpace(raw)
		switch {
		case strings.HasPrefix(line, "m="):
			inMedia, inAudio = true, false
			fields := strings.Fields(line[2:])
			if payloads == nil && len(fields) > 3 && fields[0] == "audio" && fields[2] == "RTP/AVP" {
				value, err := strconv.Atoi(fields[1])
				if err != nil || value < 1 || value > 65535 {
					continue
				}
				port, payloads, inAudio = value, fields[3:], true
			}
		case strings.HasPrefix(line, "c=IN "):
			fields := strings.Fields(line)
			if len(fields) != 3 {
				continue
			}
			address := strings.SplitN(fields[2], "/", 2)[0]
			if !inMedia {
				session = address
			} else if inAudio {
				media = address
			}
		case inMedia && !inAudio:
		case line == "a=sendrecv", line == "a=sendonly", line == "a=recvonly", line == "a=inactive":
			direction = line[2:]
		case strings.HasPrefix(line, "a=rtpmap:"):
			fields := strings.Fields(line[len("a=rtpmap:"):])
			if len(fields) >= 2 {
				codecs[fields[0]] = strings.ToUpper(fields[1])
			}
		}
	}
	if payloads == nil {
		return result, errNoCommonCodec
	}
	if media == "" {
		media = session
	}
	address, err := netip.ParseAddr(media)
	if err != nil {
		return result, errors.New("the SIP peer's SDP has no numeric media address")
	}
	result.addr = netip.AddrPortFrom(address.Unmap(), uint16(port))
	found := false
	for _, payload := range payloads {
		if !found && (payload == "8" || payload == "0") {
			found = true
			result.codec = payload[0] - '0'
		}
		if result.dtmf < 0 && strings.HasPrefix(codecs[payload], "TELEPHONE-EVENT/8000") {
			if value, err := strconv.Atoi(payload); err == nil && value >= 96 && value <= 127 {
				result.dtmf = value
			}
		}
	}
	if !found {
		return result, errNoCommonCodec
	}
	result.held = direction == "sendonly" || direction == "inactive" || address.IsUnspecified()
	return result, nil
}

// mediaSession is the RTP side of one SIP call: G.711 on the wire, 20 ms PCM
// frames towards the carrier leg.
type mediaSession struct {
	conn *net.UDPConn
	// trusted is the signalling peer. RTP is accepted only from it or from the
	// address in the SDP, so a third party cannot inject audio by port scanning.
	trusted netip.Addr
	onPCM   func([]byte)
	onDTMF  func(string)

	mu       sync.Mutex
	remote   remoteMedia
	version  uint64
	sequence uint16
	stamp    uint32
	ssrc     uint32
	id       uint64
	local    netip.Addr

	lastReceived atomic.Int64
	started      sync.Once
}

func newMediaSession(local, trusted netip.Addr, onPCM func([]byte), onDTMF func(string)) (*mediaSession, error) {
	conn, err := net.ListenUDP("udp", net.UDPAddrFromAddrPort(netip.AddrPortFrom(local, 0)))
	if err != nil {
		return nil, fmt.Errorf("open SIP audio socket: %w", err)
	}
	var seed [18]byte
	_, _ = rand.Read(seed[:])
	m := &mediaSession{
		conn: conn, trusted: trusted, onPCM: onPCM, onDTMF: onDTMF, local: local,
		sequence: binary.BigEndian.Uint16(seed[0:]),
		stamp:    binary.BigEndian.Uint32(seed[2:]),
		ssrc:     binary.BigEndian.Uint32(seed[6:]),
		id:       binary.BigEndian.Uint64(seed[10:]) >> 2,
	}
	m.lastReceived.Store(time.Now().UnixNano())
	return m, nil
}

func (m *mediaSession) Close() { _ = m.conn.Close() }

// SDP describes this leg. As an offer it lists both G.711 variants; once the
// peer's SDP is known it repeats only what was negotiated.
func (m *mediaSession) SDP() []byte {
	m.mu.Lock()
	defer m.mu.Unlock()
	m.version++
	family := "IP4"
	if m.local.Is6() {
		family = "IP6"
	}
	payloads, attributes := "8 0 101", "a=rtpmap:8 PCMA/8000\r\na=rtpmap:0 PCMU/8000\r\na=rtpmap:101 telephone-event/8000\r\na=fmtp:101 0-15\r\n"
	direction := "sendrecv"
	if m.remote.received {
		name := "PCMA"
		if m.remote.codec == payloadPCMU {
			name = "PCMU"
		}
		payloads = strconv.Itoa(int(m.remote.codec))
		attributes = fmt.Sprintf("a=rtpmap:%s %s/8000\r\n", payloads, name)
		if m.remote.dtmf >= 0 {
			payloads += fmt.Sprintf(" %d", m.remote.dtmf)
			attributes += fmt.Sprintf("a=rtpmap:%d telephone-event/8000\r\na=fmtp:%d 0-15\r\n", m.remote.dtmf, m.remote.dtmf)
		}
		if m.remote.held {
			direction = "recvonly"
		}
	}
	port := m.conn.LocalAddr().(*net.UDPAddr).Port
	return []byte(fmt.Sprintf("v=0\r\no=- %d %d IN %s %s\r\ns=NekokoLPA\r\nc=IN %s %s\r\nt=0 0\r\nm=audio %d RTP/AVP %s\r\n%sa=ptime:20\r\na=%s\r\n",
		m.id, m.version, family, m.local, family, m.local, port, payloads, attributes, direction))
}

// SetRemote applies the peer's SDP. It is also used for re-INVITE.
func (m *mediaSession) SetRemote(sdp []byte) error {
	remote, err := parseSDP(sdp)
	if err != nil {
		return err
	}
	remote.received = true
	m.mu.Lock()
	m.remote = remote
	m.mu.Unlock()
	return nil
}

func (m *mediaSession) Start() { m.started.Do(func() { go m.receive() }) }

// IdleFor reports how long the peer has sent no RTP.
func (m *mediaSession) IdleFor() time.Duration {
	return time.Since(time.Unix(0, m.lastReceived.Load()))
}

// WritePCM sends one 20 ms frame to the SIP peer.
func (m *mediaSession) WritePCM(pcm []byte) error {
	m.mu.Lock()
	defer m.mu.Unlock()
	// The media clock keeps running during hold so the peer sees a gap rather
	// than time standing still.
	m.stamp += uint32(len(pcm) / 2)
	if !m.remote.received || m.remote.held {
		return nil
	}
	payload := voicemedia.EncodeG711(pcm, m.remote.codec == payloadPCMA)
	packet := make([]byte, 12, 12+len(payload))
	packet[0], packet[1] = 0x80, m.remote.codec
	binary.BigEndian.PutUint16(packet[2:], m.sequence)
	binary.BigEndian.PutUint32(packet[4:], m.stamp)
	binary.BigEndian.PutUint32(packet[8:], m.ssrc)
	m.sequence++
	_, err := m.conn.WriteToUDPAddrPort(append(packet, payload...), m.remote.addr)
	return err
}

func (m *mediaSession) receive() {
	buffer := make([]byte, 2048)
	var pending []byte
	var lastSequence uint16
	var ssrc, lastEvent uint32
	var haveSequence, haveEvent bool
	for {
		n, source, err := m.conn.ReadFromUDPAddrPort(buffer)
		if errors.Is(err, net.ErrClosed) {
			return
		}
		if err != nil {
			// A connected-less UDP socket can surface transient ICMP errors.
			time.Sleep(5 * time.Millisecond)
			continue
		}
		source = netip.AddrPortFrom(source.Addr().Unmap(), source.Port())
		packet, ok := voicemedia.ParseRTP(buffer[:n])
		if !ok {
			continue
		}
		m.mu.Lock()
		remote := m.remote
		trusted := remote.received && (source.Addr() == remote.addr.Addr() || source.Addr() == m.trusted)
		voice := packet.PayloadType == payloadPCMA || packet.PayloadType == payloadPCMU
		if trusted && voice && source != remote.addr {
			// Symmetric RTP: reply to where the audio really comes from, which
			// differs from the SDP when the peer is behind NAT.
			m.remote.addr = source
		}
		m.mu.Unlock()
		if !trusted {
			continue
		}
		m.lastReceived.Store(time.Now().UnixNano())
		if remote.dtmf >= 0 && int(packet.PayloadType) == remote.dtmf {
			// Every packet of one key press shares a timestamp, and the end
			// packet is repeated, so the first packet alone reports the key.
			if len(packet.Payload) >= 4 && (!haveEvent || packet.Timestamp != lastEvent) {
				haveEvent, lastEvent = true, packet.Timestamp
				if digit, ok := dtmfDigit(packet.Payload[0]); ok && m.onDTMF != nil {
					m.onDTMF(digit)
				}
			}
			continue
		}
		if !voice {
			continue
		}
		if haveSequence && packet.SSRC == ssrc && int16(packet.Sequence-lastSequence) <= 0 {
			continue // late or duplicated
		}
		if packet.SSRC != ssrc {
			pending = pending[:0]
		}
		haveSequence, ssrc, lastSequence = true, packet.SSRC, packet.Sequence
		// Peers may use any packet time (30 ms is common), while the carrier
		// leg takes exactly 20 ms frames.
		pending = append(pending, voicemedia.DecodeG711(packet.Payload, packet.PayloadType == payloadPCMA)...)
		offset := 0
		for ; len(pending)-offset >= pcmFrameBytes; offset += pcmFrameBytes {
			m.onPCM(pending[offset : offset+pcmFrameBytes])
		}
		pending = append(pending[:0], pending[offset:]...)
	}
}

func dtmfDigit(event byte) (string, bool) {
	if event > 11 {
		return "", false
	}
	return "0123456789*#"[event : event+1], true
}
