// Hand-written (listed in .openapi-generator-ignore): the opt-in retry policy (see WithMaxRetries).

package roamify

import (
	"context"
	"math/rand"
	"net/http"
	"strconv"
	"strings"
	"time"
)

const (
	retryBaseDelay = 500 * time.Millisecond
	retryMaxDelay  = 30 * time.Second
)

// shouldRetry says whether a failed attempt may be sent again. A 429 is refused before the endpoint runs, so it is
// retried for every method. A network error or a 500/502/503/504 is retried only for GET: a POST or PUT may already
// have created an order, a voucher batch or a policy. Use referenceId to make an order safe to send again yourself.
func shouldRetry(method string, e *Error) bool {
	if e.Status == http.StatusTooManyRequests {
		return true
	}
	if method != http.MethodGet {
		return false
	}
	if e.Status == 0 {
		return e.network
	}
	switch e.Status {
	case http.StatusInternalServerError, http.StatusBadGateway, http.StatusServiceUnavailable, http.StatusGatewayTimeout:
		return true
	}
	return false
}

// retryPolicy computes waits; its fields are replaced in tests.
type retryPolicy struct {
	random func() float64 // in [0, 1)
	now    func() time.Time
	sleep  func(ctx context.Context, d time.Duration) error
}

func defaultRetryPolicy() retryPolicy {
	return retryPolicy{random: rand.Float64, now: time.Now, sleep: sleepContext}
}

// delay is the wait before retry n (1-based): Retry-After when the answer sends one (seconds or an HTTP date), else
// exponential backoff from 500 ms (x2 per retry) with full jitter. Both are capped at 30 seconds.
func (p retryPolicy) delay(n int, headers http.Header) time.Duration {
	if after, ok := p.retryAfter(headers); ok {
		return min(after, retryMaxDelay)
	}
	ceiling := retryMaxDelay
	if n-1 < 16 {
		if step := retryBaseDelay << (n - 1); step < ceiling {
			ceiling = step
		}
	}
	return time.Duration(p.random() * float64(ceiling))
}

// retryAfter reads Retry-After as whole seconds or an HTTP date; an invalid value is ignored.
func (p retryPolicy) retryAfter(headers http.Header) (time.Duration, bool) {
	value := strings.TrimSpace(headers.Get("Retry-After"))
	if value == "" {
		return 0, false
	}
	if seconds, err := strconv.ParseInt(value, 10, 64); err == nil {
		if seconds < 0 {
			return 0, false
		}
		if seconds > int64(retryMaxDelay/time.Second) {
			return retryMaxDelay, true
		}
		return time.Duration(seconds) * time.Second, true
	}
	if at, err := http.ParseTime(value); err == nil {
		wait := at.Sub(p.now())
		if wait < 0 {
			wait = 0
		}
		return wait, true
	}
	return 0, false
}

func sleepContext(ctx context.Context, d time.Duration) error {
	if d <= 0 {
		return ctx.Err()
	}
	timer := time.NewTimer(d)
	defer timer.Stop()
	select {
	case <-ctx.Done():
		return ctx.Err()
	case <-timer.C:
		return nil
	}
}
