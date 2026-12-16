// Hand-written (listed in .openapi-generator-ignore): the one error type of every failed call.

package roamify

import (
	"context"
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

// The named errors. A *Error matches them with errors.Is, chosen by its status, so a caller can test one case without
// reading Status:
//
//	if errors.Is(err, roamify.ErrNotFound) { ... }
//
// Each is a sentinel to compare against, never returned by itself: the error returned is always a *Error.
var (
	// ErrBadRequest matches a 400 answer.
	ErrBadRequest = errors.New("roamify: bad request")
	// ErrAuthentication matches a 401 answer, and a 404 whose code is API_KEY_NOT_FOUND or whose message contains
	// "api key not found" (any case): the API answers an unknown access token with 404.
	ErrAuthentication = errors.New("roamify: authentication failed")
	// ErrPermissionDenied matches a 403 answer.
	ErrPermissionDenied = errors.New("roamify: permission denied")
	// ErrNotFound matches any other 404 answer.
	ErrNotFound = errors.New("roamify: not found")
	// ErrConflict matches a 409 answer.
	ErrConflict = errors.New("roamify: conflict")
	// ErrUnprocessableEntity matches a 422 answer.
	ErrUnprocessableEntity = errors.New("roamify: unprocessable entity")
	// ErrRateLimit matches a 429 answer.
	ErrRateLimit = errors.New("roamify: rate limited")
	// ErrInternalServer matches an answer with status 500 or above.
	ErrInternalServer = errors.New("roamify: internal server error")
	// ErrConnection matches a failure where no answer arrived (network error, timeout, cancelled context).
	ErrConnection = errors.New("roamify: connection failed")
	// ErrTimeout matches a request that timed out. A timeout also matches ErrConnection.
	ErrTimeout = errors.New("roamify: request timed out")
)

// Error is the error of every failed call. Read it with errors.As:
//
//	var apiErr *roamify.Error
//	if errors.As(err, &apiErr) && apiErr.Status == 404 { ... }
//
// or test one case with errors.Is and the named errors (ErrNotFound, ErrRateLimit, ...).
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
	timeout bool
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

// Is reports whether the error matches target, one of the named errors (ErrNotFound, ErrTimeout, ...), so that
// errors.Is(err, roamify.ErrNotFound) works. An answer with a status that has no named error matches none of them.
// errors.Is also goes on to the underlying error, so errors.Is(err, context.DeadlineExceeded) still works.
func (e *Error) Is(target error) bool {
	if e == nil {
		return false
	}
	switch target {
	case ErrConnection:
		return e.Status == 0 && e.network
	case ErrTimeout:
		return e.Status == 0 && e.network && e.timeout
	}
	return target != nil && e.named() == target
}

// named returns the named error of an answer from the API, chosen by its status, or nil when none applies.
func (e *Error) named() error {
	switch {
	case e.Status == http.StatusBadRequest:
		return ErrBadRequest
	case e.Status == http.StatusUnauthorized:
		return ErrAuthentication
	case e.Status == http.StatusForbidden:
		return ErrPermissionDenied
	case e.Status == http.StatusNotFound:
		if e.Code == "API_KEY_NOT_FOUND" || strings.Contains(strings.ToLower(e.Message), "api key not found") {
			return ErrAuthentication
		}
		return ErrNotFound
	case e.Status == http.StatusConflict:
		return ErrConflict
	case e.Status == http.StatusUnprocessableEntity:
		return ErrUnprocessableEntity
	case e.Status == http.StatusTooManyRequests:
		return ErrRateLimit
	case e.Status >= http.StatusInternalServerError:
		return ErrInternalServer
	}
	return nil
}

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
		e.timeout = errors.Is(err, context.DeadlineExceeded) || (errors.As(err, &netErr) && netErr.Timeout())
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
