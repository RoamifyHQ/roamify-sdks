// Hand-written (listed in .openapi-generator-ignore): the one error type of every failed call.

package roamify

import (
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net"
	"net/http"
	"net/url"
	"strconv"
	"strings"
)

// Error is the error of every failed call. Read it with errors.As:
//
//	var apiErr *roamify.Error
//	if errors.As(err, &apiErr) && apiErr.Status == 404 { ... }
//
// For an answer from the API, Status is the HTTP status and Body the parsed JSON body (or the raw text when it is not
// JSON). The API sends three error forms, all read into the same fields:
//
//   - {"message": "...", "status": "failed"} (most errors),
//   - {"message": "...", "status": "failed", "code": "REFUND_NOT_ELIGIBLE", ...} (refund endpoints),
//   - {"error": "..."} (validation errors and unexpected 500s).
//
// An unknown access token answers 404 ("API key not found"). The instant order's 400 carries a "recovery" object in
// Body. When no answer arrived (network error, timeout, cancelled context), Status is 0 and Unwrap returns the cause.
type Error struct {
	// Status is the HTTP status, or 0 when no answer arrived.
	Status int
	// Message is the body's "message", else its "error", else the HTTP reason (or the network error).
	Message string
	// Code is the body's machine-readable "code" (refund endpoints, for example REFUND_NOT_ELIGIBLE), or "" when none.
	Code string
	// Body is the parsed JSON body (map[string]any for an object), the raw text when it is not JSON, or nil.
	Body any
	// Headers are the response headers, or nil when no answer arrived.
	Headers http.Header
	// Err is the underlying error: the network error, or the decoding error of a malformed success answer.
	Err error

	network bool
}

// Error formats the error as "roamify: <status> <message> (<code>)".
func (e *Error) Error() string {
	var b strings.Builder
	b.WriteString("roamify: ")
	if e.Status != 0 {
		b.WriteString(strconv.Itoa(e.Status))
		b.WriteString(" ")
	}
	b.WriteString(e.Message)
	if e.Code != "" {
		b.WriteString(" (")
		b.WriteString(e.Code)
		b.WriteString(")")
	}
	return b.String()
}

// Unwrap returns the underlying error, if any.
func (e *Error) Unwrap() error { return e.Err }

// toError builds the Error of a failed attempt from what the generated service returned.
func toError(resp *http.Response, err error) *Error {
	if resp == nil {
		e := &Error{Err: err, Message: "request failed"}
		if err != nil {
			e.Message = err.Error()
		}
		var urlErr *url.Error
		var netErr net.Error
		e.network = errors.As(err, &urlErr) || errors.As(err, &netErr)
		return e
	}
	e := &Error{Status: resp.StatusCode, Headers: resp.Header}
	var raw []byte
	if resp.Body != nil {
		raw, _ = io.ReadAll(resp.Body)
		_ = resp.Body.Close()
	}
	if len(strings.TrimSpace(string(raw))) > 0 {
		var parsed any
		if json.Unmarshal(raw, &parsed) == nil {
			e.Body = parsed
		} else {
			e.Body = string(raw)
		}
	}
	if fields, ok := e.Body.(map[string]any); ok {
		if s, ok := fields["message"].(string); ok && s != "" {
			e.Message = s
		} else if s, ok := fields["error"].(string); ok && s != "" {
			e.Message = s
		}
		switch code := fields["code"].(type) {
		case string:
			e.Code = code
		case float64:
			e.Code = strconv.FormatFloat(code, 'f', -1, 64)
		}
	}
	if resp.StatusCode < 300 {
		// A success status whose body did not decode into the response model.
		e.Err = err
		e.Message = "could not decode the response"
		if err != nil {
			e.Message += ": " + err.Error()
		}
		return e
	}
	if e.Message == "" {
		e.Message = http.StatusText(resp.StatusCode)
		if e.Message == "" {
			e.Message = fmt.Sprintf("HTTP %d", resp.StatusCode)
		}
	}
	return e
}
