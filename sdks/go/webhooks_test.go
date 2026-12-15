package roamify

import "testing"

const (
	webhookSecret    = "whsec_test"
	webhookBody      = `{"event":"esim.status","iccid":"8988000000000000001"}`
	webhookSignature = "5fa1004138cd4f79a259cf7749eb89d4d61c923acf1de87133e21bbd4c209973"
)

func TestWebhookSignatureSharedVector(t *testing.T) {
	if WebhookSignatureHeader != "X-Roamify-Signature" {
		t.Errorf("header %q", WebhookSignatureHeader)
	}
	if !Webhooks.VerifySignature([]byte(webhookBody), webhookSignature, webhookSecret) {
		t.Error("the shared test vector does not verify")
	}
}

func TestWebhookSignatureUppercaseAndWhitespace(t *testing.T) {
	upper := "  5FA1004138CD4F79A259CF7749EB89D4D61C923ACF1DE87133E21BBD4C209973\n"
	if !Webhooks.VerifySignature([]byte(webhookBody), upper, webhookSecret) {
		t.Error("uppercase hex with whitespace does not verify")
	}
}

func TestWebhookSignatureMismatches(t *testing.T) {
	cases := map[string]struct{ body, sig, secret string }{
		"other signature":  {webhookBody, "0" + webhookSignature[1:], webhookSecret},
		"one byte changed": {webhookBody[:len(webhookBody)-2] + "2}", webhookSignature, webhookSecret},
		"other secret":     {webhookBody, webhookSignature, "whsec_other"},
		"empty signature":  {webhookBody, "", webhookSecret},
		"empty secret":     {webhookBody, webhookSignature, ""},
		"not hex":          {webhookBody, "zz" + webhookSignature[2:], webhookSecret},
		"truncated":        {webhookBody, webhookSignature[:62], webhookSecret},
	}
	for name, tc := range cases {
		if Webhooks.VerifySignature([]byte(tc.body), tc.sig, tc.secret) {
			t.Errorf("%s: verified", name)
		}
	}
}
