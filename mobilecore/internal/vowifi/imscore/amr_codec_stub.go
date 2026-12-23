//go:build !((ios && arm64) || (android && (arm64 || arm || amd64)) || (darwin && arm64 && amrcodec && !ios))

package imscore

import "fmt"

type amrNBCodec struct{}

func AMRNBAvailable() bool { return false }

func newAMRNBCodec() (*amrNBCodec, error) {
	return nil, fmt.Errorf("imscore: AMR-NB is not part of this build")
}

func (c *amrNBCodec) encode([]byte) ([]byte, error) {
	return nil, fmt.Errorf("imscore: AMR-NB encoder is unavailable")
}

func (c *amrNBCodec) decode([]byte) ([]byte, error) {
	return nil, fmt.Errorf("imscore: AMR-NB decoder is unavailable")
}

func (c *amrNBCodec) close() {}
