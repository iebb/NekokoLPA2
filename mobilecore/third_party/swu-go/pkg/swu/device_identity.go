package swu

import (
	"github.com/1239t/swu-go/pkg/ikev2"
	"github.com/1239t/swu-go/pkg/sim"
)

// Identity Type values of the 3GPP DEVICE_IDENTITY notify (TS 24.302 §8.2.9.2).
const (
	deviceIdentityIMEI   byte = 1
	deviceIdentityIMEISV byte = 2
)

// encodeDeviceIdentity builds the Notify Data of DEVICE_IDENTITY: a 2-octet
// length of what follows, the Identity Type, then the identity in TBCD (two
// digits per octet, first digit in the low nibble, an odd last digit padded
// with 0xF). A 15-digit value is an IMEI and a 16-digit one an IMEISV.
func encodeDeviceIdentity(digits string) ([]byte, bool) {
	var identityType byte
	switch len(digits) {
	case 15:
		identityType = deviceIdentityIMEI
	case 16:
		identityType = deviceIdentityIMEISV
	default:
		return nil, false
	}
	tbcd := make([]byte, (len(digits)+1)/2)
	for i := 0; i < len(digits); i++ {
		d := digits[i]
		if d < '0' || d > '9' {
			return nil, false
		}
		if i%2 == 0 {
			tbcd[i/2] = 0xF0 | (d - '0')
		} else {
			tbcd[i/2] = tbcd[i/2]&0x0F | (d-'0')<<4
		}
	}
	length := 1 + len(tbcd)
	out := make([]byte, 0, 2+length)
	out = append(out, byte(length>>8), byte(length), identityType)
	return append(out, tbcd...), true
}

// deviceIdentityNotify returns the DEVICE_IDENTITY notify for this device, or
// nil when it is disabled or there is no usable IMEI.
func (s *Session) deviceIdentityNotify() *ikev2.EncryptedPayloadNotify {
	if !s.cfg.deviceIdentityIsEnabled() {
		return nil
	}
	p, ok := s.cfg.SIM.(sim.IMEIProvider)
	if !ok {
		return nil
	}
	imei, err := p.GetIMEI()
	if err != nil || imei == "" {
		return nil
	}
	data, ok := encodeDeviceIdentity(imei)
	if !ok {
		s.Logger.Warn("IKE_AUTH: IMEI is not 15 or 16 digits; DEVICE_IDENTITY omitted")
		return nil
	}
	return &ikev2.EncryptedPayloadNotify{
		ProtocolID: ikev2.ProtoNone,
		NotifyType: ikev2.DEVICE_IDENTITY_3GPP,
		NotifyData: data,
	}
}

// requestsDeviceIdentity reports whether an IKE_AUTH response asks for the
// device identity (TS 24.302 §7.2.2); the reply must carry it.
func requestsDeviceIdentity(payloads []ikev2.Payload) bool {
	for _, p := range payloads {
		if n, ok := p.(*ikev2.EncryptedPayloadNotify); ok &&
			n.NotifyType == ikev2.DEVICE_IDENTITY_3GPP {
			return true
		}
	}
	return false
}
