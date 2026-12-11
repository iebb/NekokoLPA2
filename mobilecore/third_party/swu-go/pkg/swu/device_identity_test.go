package swu

import (
	"bytes"
	"testing"

	"github.com/1239t/swu-go/pkg/ikev2"
	"go.uber.org/zap"
)

func TestEncodeDeviceIdentityFollowsTS24302(t *testing.T) {
	for _, tc := range []struct {
		digits string
		want   []byte
	}{
		// IMEI: length 9, type 1, 8 octets of TBCD with an 0xF filler.
		{"351234567890124", []byte{0x00, 0x09, 0x01, 0x53, 0x21, 0x43, 0x65, 0x87, 0x09, 0x21, 0xF4}},
		// IMEISV: length 9, type 2, 16 digits fill 8 octets exactly.
		{"3512345678901201", []byte{0x00, 0x09, 0x02, 0x53, 0x21, 0x43, 0x65, 0x87, 0x09, 0x21, 0x10}},
	} {
		got, ok := encodeDeviceIdentity(tc.digits)
		if !ok || !bytes.Equal(got, tc.want) {
			t.Errorf("encodeDeviceIdentity(%q) = % X, %t; want % X", tc.digits, got, ok, tc.want)
		}
	}
	for _, bad := range []string{"", "35123456789012", "35123456789012A", "35123456789012345"} {
		if got, ok := encodeDeviceIdentity(bad); ok {
			t.Errorf("encodeDeviceIdentity(%q) accepted: % X", bad, got)
		}
	}
}

func TestIKEAuthInitSendsOneStandardDeviceIdentity(t *testing.T) {
	session := NewSession(&Config{SIM: &effectiveConfigSIM{}, APN: "ims", IPStack: "ipv4"}, zap.NewNop())
	payloads, err := session.buildIKEAuthInitPayloads()
	if err != nil {
		t.Fatal(err)
	}
	var found []*ikev2.EncryptedPayloadNotify
	for _, payload := range payloads {
		if n, ok := payload.(*ikev2.EncryptedPayloadNotify); ok {
			if n.NotifyType == ikev2.CLONE_IKE_SA_SUPPORTED {
				t.Fatal("IMEI sent as CLONE_IKE_SA_SUPPORTED")
			}
			if n.NotifyType == ikev2.DEVICE_IDENTITY_3GPP {
				found = append(found, n)
			}
		}
	}
	if len(found) != 1 {
		t.Fatalf("DEVICE_IDENTITY notifies = %d, want 1", len(found))
	}
	encoded, err := found[0].Encode()
	if err != nil {
		t.Fatal(err)
	}
	want := []byte{0x00, 0x00, 0xA0, 0x8D, 0x00, 0x09, 0x01, 0x53, 0x21, 0x43, 0x65, 0x87, 0x09, 0x21, 0xF4}
	if !bytes.Equal(encoded, want) {
		t.Fatalf("notify body = % X, want % X", encoded, want)
	}
}

type imeiTestSIM struct{ eapProviderTestSIM }

func (*imeiTestSIM) GetIMEI() (string, error) { return "351234567890124", nil }

func TestEAPResponseAnswersDeviceIdentityRequest(t *testing.T) {
	for _, requested := range []bool{false, true} {
		f := newPeerFixture(t, nil)
		f.s.cfg.SIM = &imeiTestSIM{}
		f.s.cfg.ValidateRemoteCertificate = false
		initial := []ikev2.Payload{f.id}
		if requested {
			initial = append(initial, &ikev2.EncryptedPayloadNotify{
				NotifyType: ikev2.DEVICE_IDENTITY_3GPP,
				NotifyData: []byte{0x00, 0x01, deviceIdentityIMEI},
			})
		}
		initial = append(initial, &ikev2.EncryptedPayloadEAP{EAPMessage: []byte{1, 1, 0, 5, 1}})
		response, err := f.s.processAuthEAPResponse(3, initial)
		if err != nil {
			t.Fatal(err)
		}
		var answered bool
		for _, payload := range response {
			if n, ok := payload.(*ikev2.EncryptedPayloadNotify); ok && n.NotifyType == ikev2.DEVICE_IDENTITY_3GPP {
				answered = n.ProtocolID == ikev2.ProtoNone && len(n.NotifyData) == 11
			}
		}
		if answered != requested {
			t.Fatalf("requested=%t answered=%t response=%#v", requested, answered, response)
		}
	}
}
