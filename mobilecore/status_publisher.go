package mobilecore

import (
	"time"

	"proletarius.local/core/internal/vowifi/imscore"
)

// mediaCounterInterval bounds how often RTP counters alone produce an event.
// They change with every packet, and each event costs the host a JSON decode,
// a call-history write and a UI rebuild.
const mediaCounterInterval = 5 * time.Second

// statusPublisher decides which periodic status snapshots the host sees: any
// real change at once, moving counters occasionally.
type statusPublisher struct {
	state  string
	event  string
	sentAt time.Time
}

func (p *statusPublisher) next(status map[string]any, now time.Time) (string, bool) {
	event := marshalJSON(status)
	if event == p.event {
		return "", false
	}
	state := event
	if call, ok := status["call"].(imscore.CallState); ok {
		quiet := call
		quiet.RTPTransmitted, quiet.RTPReceived, quiet.AudioDecodeErrors, quiet.AudioTransportErrors = 0, 0, 0, 0
		status["call"] = quiet
		state = marshalJSON(status)
		status["call"] = call
	}
	if state == p.state && now.Sub(p.sentAt) < mediaCounterInterval {
		return "", false
	}
	p.state, p.event, p.sentAt = state, event, now
	return event, true
}
