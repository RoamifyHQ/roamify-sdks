// Hand-written (listed in .openapi-generator-ignore): verification of the signature Roamify puts on webhooks.

package roamify

import (
	"crypto/hmac"
	"crypto/sha256"
	"encoding/hex"
	"strings"
)

// WebhookSignatureHeader is the header that carries a webhook's signature.
const WebhookSignatureHeader = "X-Roamify-Signature"

// WebhooksHelper groups the webhook helpers. Use it through the Webhooks variable.
type WebhooksHelper struct{}

// Webhooks verifies webhook signatures:
//
//	ok := roamify.Webhooks.VerifySignature(rawBody, r.Header.Get(roamify.WebhookSignatureHeader), secret)
var Webhooks WebhooksHelper

// VerifySignature reports whether signature is the hex HMAC-SHA256 of rawBody with the webhook secret. rawBody must be
// the request body exactly as received (not re-encoded JSON). The comparison is constant-time; the hex may be in either
// case and surrounding whitespace is ignored. An empty signature or secret gives false.
func (WebhooksHelper) VerifySignature(rawBody []byte, signature, secret string) bool {
	signature = strings.ToLower(strings.TrimSpace(signature))
	if signature == "" || secret == "" {
		return false
	}
	given, err := hex.DecodeString(signature)
	if err != nil {
		return false
	}
	mac := hmac.New(sha256.New, []byte(secret))
	mac.Write(rawBody)
	return hmac.Equal(given, mac.Sum(nil))
}
