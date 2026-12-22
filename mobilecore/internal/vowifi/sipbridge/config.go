// Package sipbridge links the reader's VoWiFi line to a third-party SIP
// server. It registers as an ordinary SIP account and joins calls between that
// account and the carrier line, so a softphone or PBX can use the SIM's number.
package sipbridge

import (
	"errors"
	"net"
	"net/url"
	"strconv"
	"strings"
)

// Config is the user's SIP account plus the bridge policy.
type Config struct {
	Enabled   bool   `json:"enabled"`
	Server    string `json:"server"`    // host, host:port or [v6]:port
	Transport string `json:"transport"` // udp (default), tcp or tls
	Username  string `json:"username"`
	AuthUser  string `json:"auth_user"` // defaults to Username
	Password  string `json:"password"`
	// ForwardTo is the extension or number on the SIP server that rings for an
	// incoming carrier call. Empty leaves incoming calls to the app alone.
	ForwardTo string `json:"forward_to"`
	// AllowOutgoing lets calls arriving from the SIP server dial out on the SIM.
	AllowOutgoing bool `json:"allow_outgoing"`
}

// Normalize validates the account and fills in defaults.
func (c Config) Normalize() (Config, error) {
	c.Server = strings.TrimSpace(c.Server)
	c.Username = strings.TrimSpace(c.Username)
	c.AuthUser = strings.TrimSpace(c.AuthUser)
	c.ForwardTo = strings.TrimSpace(c.ForwardTo)
	c.Transport = strings.ToLower(strings.TrimSpace(c.Transport))
	if c.Transport == "" {
		c.Transport = "udp"
	}
	switch c.Transport {
	case "udp", "tcp", "tls":
	default:
		return c, errors.New("SIP transport must be UDP, TCP or TLS")
	}
	if host, _, err := splitServer(c.Server); err != nil || host == "" {
		return c, errors.New("SIP server must be a host name or host:port")
	}
	if c.Username == "" || !isURIUser(c.Username) {
		return c, errors.New("SIP user name is missing or invalid")
	}
	if c.AuthUser == "" {
		c.AuthUser = c.Username
	}
	if c.ForwardTo != "" && !isURIUser(c.ForwardTo) {
		return c, errors.New("SIP extension to ring is invalid")
	}
	return c, nil
}

// splitServer returns port 0 when none was given.
func splitServer(server string) (string, int, error) {
	if ip := net.ParseIP(strings.Trim(server, "[]")); ip != nil {
		return ip.String(), 0, nil
	}
	if !strings.Contains(server, ":") {
		if strings.ContainsAny(server, "/@<>;?, \t\r\n") {
			return "", 0, errors.New("invalid host")
		}
		return server, 0, nil
	}
	host, portText, err := net.SplitHostPort(server)
	if err != nil {
		return "", 0, err
	}
	port, err := strconv.Atoi(portText)
	if err != nil || port < 1 || port > 65535 || strings.ContainsAny(host, "/@<>;?, \t\r\n") {
		return "", 0, errors.New("invalid host or port")
	}
	return host, port, nil
}

// isURIUser accepts the RFC 3261 user part without escapes or parameters, so
// user input can never add headers or URI parameters to a request.
func isURIUser(value string) bool {
	if value == "" || len(value) > 128 {
		return false
	}
	for _, r := range value {
		switch {
		case r >= 'a' && r <= 'z', r >= 'A' && r <= 'Z', r >= '0' && r <= '9':
		case strings.ContainsRune("-_.!~*'()+$&=", r):
		default:
			return false
		}
	}
	return true
}

// dialableNumber extracts a phone number from a SIP URI user part. Anything
// that is not plainly a number is refused rather than guessed at: the result
// is dialled on the user's SIM.
func dialableNumber(user string) (string, bool) {
	if decoded, err := url.PathUnescape(user); err == nil {
		user = decoded
	}
	if i := strings.IndexByte(user, ';'); i >= 0 {
		user = user[:i]
	}
	user = strings.NewReplacer(" ", "", "-", "", ".", "", "(", "", ")", "").Replace(user)
	digits := 0
	for i, r := range user {
		switch {
		case r >= '0' && r <= '9':
			digits++
		case r == '+' && i == 0:
		case r == '*' || r == '#':
		default:
			return "", false
		}
	}
	return user, digits > 0 && len(user) <= 32
}
