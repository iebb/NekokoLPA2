package mobilecore

import (
	"context"
	"errors"

	"proletarius.local/core/internal/vowifi/imscore"
	"proletarius.local/core/internal/vowifi/sipbridge"
)

// bridgeLine exposes one run's IMS voice line to the SIP bridge.
type bridgeLine struct {
	engine *Engine
	run    *runningSession
}

func (l *bridgeLine) service() *imscore.Service {
	l.engine.mu.Lock()
	defer l.engine.mu.Unlock()
	if l.engine.run != l.run {
		return nil
	}
	return l.run.service
}

func (l *bridgeLine) Ready() bool {
	service := l.service()
	if service == nil {
		return false
	}
	l.engine.mu.Lock()
	checking := l.run.checking
	l.engine.mu.Unlock()
	return !checking && service.CallReady()
}

func (l *bridgeLine) Dial(ctx context.Context, number string) error {
	service := l.service()
	if service == nil {
		return errors.New("IMS is not ready")
	}
	return service.DialCall(ctx, number)
}

func (l *bridgeLine) Answer(ctx context.Context) error {
	service := l.service()
	if service == nil {
		return errors.New("IMS is not ready")
	}
	return service.AnswerCall(ctx)
}

func (l *bridgeLine) Reject() error {
	service := l.service()
	if service == nil {
		return errors.New("IMS is not ready")
	}
	return service.RejectCall()
}

func (l *bridgeLine) Hangup(ctx context.Context) error {
	service := l.service()
	if service == nil {
		return nil
	}
	return service.HangupCall(ctx)
}

func (l *bridgeLine) DTMF(ctx context.Context, digit string) error {
	service := l.service()
	if service == nil {
		return errors.New("IMS is not ready")
	}
	return service.SendCallDTMF(ctx, digit)
}

func (l *bridgeLine) Call() sipbridge.Call {
	service := l.service()
	if service == nil {
		return sipbridge.Call{State: "unavailable"}
	}
	call := service.CallStatus()
	l.engine.syncAudio(call)
	return bridgeCall(call)
}

func (l *bridgeLine) WritePCM(frame []byte) error { return l.engine.writePCM(frame) }
func (l *bridgeLine) ReadPCM() []byte             { return l.engine.readPCM() }

func bridgeCall(call imscore.CallState) sipbridge.Call {
	return sipbridge.Call{ID: call.CallID, State: call.State, Direction: call.Direction, Peer: call.Peer, MediaReady: call.MediaReady, RejectCode: call.RejectCode}
}

func (e *Engine) bridgeChanged(run *runningSession) {
	e.mu.Lock()
	current := e.run == run && run.ctx.Err() == nil
	e.mu.Unlock()
	if current {
		e.host.OnEvent(e.Status())
	}
}

// audioBridged reports that call audio belongs to the SIP side, so the host's
// microphone and speaker must stay out of it.
func (e *Engine) audioBridged() bool {
	e.mu.Lock()
	run := e.run
	e.mu.Unlock()
	return run != nil && run.bridge != nil && run.bridge.Owns()
}
