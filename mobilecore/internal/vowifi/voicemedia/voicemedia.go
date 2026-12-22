// Package voicemedia holds the 8 kHz voice primitives shared by the IMS and
// SIP bridge call legs.
package voicemedia

import "encoding/binary"

// RTPPacket is a validated RTP v2 packet with CSRC, extension and padding
// removed. Payload aliases the input buffer.
type RTPPacket struct {
	Payload     []byte
	PayloadType byte
	Sequence    uint16
	Timestamp   uint32
	Marker      bool
	SSRC        uint32
}

// ParseRTP validates and splits one RTP packet.
func ParseRTP(packet []byte) (RTPPacket, bool) {
	if len(packet) < 12 || packet[0]>>6 != 2 {
		return RTPPacket{}, false
	}
	offset := 12 + int(packet[0]&0x0f)*4
	if offset > len(packet) {
		return RTPPacket{}, false
	}
	if packet[0]&0x10 != 0 {
		if offset+4 > len(packet) {
			return RTPPacket{}, false
		}
		extensionWords := int(binary.BigEndian.Uint16(packet[offset+2 : offset+4]))
		offset += 4 + extensionWords*4
		if offset > len(packet) {
			return RTPPacket{}, false
		}
	}
	end := len(packet)
	if packet[0]&0x20 != 0 {
		padding := int(packet[len(packet)-1])
		if padding == 0 || padding > end-offset {
			return RTPPacket{}, false
		}
		end -= padding
	}
	if offset >= end {
		return RTPPacket{}, false
	}
	return RTPPacket{
		Payload:     packet[offset:end],
		PayloadType: packet[1] & 0x7f,
		Sequence:    binary.BigEndian.Uint16(packet[2:4]),
		Timestamp:   binary.BigEndian.Uint32(packet[4:8]),
		Marker:      packet[1]&0x80 != 0,
		SSRC:        binary.BigEndian.Uint32(packet[8:12]),
	}, true
}

// EncodeG711 converts signed 16-bit little-endian PCM to A-law or mu-law.
func EncodeG711(pcm []byte, alaw bool) []byte {
	out := make([]byte, len(pcm)/2)
	for i := range out {
		s := int16(binary.LittleEndian.Uint16(pcm[i*2:]))
		if alaw {
			out[i] = linearToALaw(s)
		} else {
			out[i] = linearToMuLaw(s)
		}
	}
	return out
}

// DecodeG711 converts A-law or mu-law to signed 16-bit little-endian PCM.
func DecodeG711(data []byte, alaw bool) []byte {
	out := make([]byte, len(data)*2)
	for i, b := range data {
		var s int16
		if alaw {
			s = aLawToLinear(b)
		} else {
			s = muLawToLinear(b)
		}
		binary.LittleEndian.PutUint16(out[i*2:], uint16(s))
	}
	return out
}

func linearToMuLaw(sample int16) byte {
	s := int(sample)
	sign := byte(0)
	if s < 0 {
		sign = 0x80
		s = -s
	}
	if s > 32635 {
		s = 32635
	}
	s += 132
	exp := 7
	for mask := 0x4000; exp > 0 && s&mask == 0; mask >>= 1 {
		exp--
	}
	mant := (s >> (exp + 3)) & 0x0f
	return ^(sign | byte(exp<<4) | byte(mant))
}
func muLawToLinear(v byte) int16 {
	v = ^v
	t := ((int(v) & 0x0f) << 3) + 132
	t <<= (v & 0x70) >> 4
	if v&0x80 != 0 {
		return int16(132 - t)
	}
	return int16(t - 132)
}
func linearToALaw(sample int16) byte {
	s := int(sample)
	sign := byte(0x80)
	if s < 0 {
		sign = 0
		s = -s - 1
	}
	if s > 32767 {
		s = 32767
	}
	var exp int
	if s >= 256 {
		for v := s >> 8; v > 1; v >>= 1 {
			exp++
		}
		exp++
		if exp > 7 {
			exp = 7
		}
	}
	mant := byte((s >> uint(exp+3)) & 0x0f)
	if exp == 0 {
		mant = byte((s >> 4) & 0x0f)
	}
	return (sign | byte(exp<<4) | mant) ^ 0x55
}
func aLawToLinear(v byte) int16 {
	v ^= 0x55
	t := int(v&0x0f) << 4
	exp := int((v & 0x70) >> 4)
	if exp == 0 {
		t += 8
	} else {
		t += 0x108
		t <<= uint(exp - 1)
	}
	if v&0x80 == 0 {
		return int16(-t)
	}
	return int16(t)
}
