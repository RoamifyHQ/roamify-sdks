package roamify

import (
	"context"
	"errors"
	"fmt"
	"net/http"
	"net/http/httptest"
	"net/url"
	"strings"
	"sync"
	"testing"
	"time"
)

// reply is one canned answer of the fake server.
type reply struct {
	status  int
	body    string
	headers map[string]string
	delay   time.Duration
}

type fakeServer struct {
	*httptest.Server
	mu       sync.Mutex
	replies  []reply
	requests []*http.Request
}

// newFakeServer answers the requests in order with replies; the last reply repeats.
func newFakeServer(t *testing.T, replies ...reply) *fakeServer {
	t.Helper()
	f := &fakeServer{replies: replies}
	f.Server = httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		f.mu.Lock()
		f.requests = append(f.requests, r.Clone(context.Background()))
		i := len(f.requests) - 1
		if i >= len(f.replies) {
			i = len(f.replies) - 1
		}
		rep := f.replies[i]
		f.mu.Unlock()
		if rep.delay > 0 {
			time.Sleep(rep.delay)
		}
		w.Header().Set("Content-Type", "application/json")
		for k, v := range rep.headers {
			w.Header().Set(k, v)
		}
		w.WriteHeader(rep.status)
		_, _ = w.Write([]byte(rep.body))
	}))
	t.Cleanup(f.Close)
	return f
}

func (f *fakeServer) count() int {
	f.mu.Lock()
	defer f.mu.Unlock()
	return len(f.requests)
}

// newTestClient returns a client for the fake server whose retry waits are recorded instead of slept.
func newTestClient(t *testing.T, f *fakeServer, opts ...Option) (*Client, *[]time.Duration) {
	t.Helper()
	c, err := New("test-key", append([]Option{WithBaseURL(f.URL)}, opts...)...)
	if err != nil {
		t.Fatal(err)
	}
	var waits []time.Duration
	c.retry.sleep = func(_ context.Context, d time.Duration) error {
		waits = append(waits, d)
		return nil
	}
	c.retry.random = func() float64 { return 0.5 }
	return c, &waits
}

// --- environments and options ---

func TestEnvironmentDefaultsToProduction(t *testing.T) {
	c, err := New("k")
	if err != nil {
		t.Fatal(err)
	}
	if c.BaseURL() != "https://api.getroamify.com" {
		t.Fatalf("base URL %s", c.BaseURL())
	}
}

func TestEnvironmentURLs(t *testing.T) {
	for env, want := range map[Environment]string{
		Production:  "https://api.getroamify.com",
		Development: "https://api-dev.getroamify.com",
	} {
		c, err := New("k", WithEnvironment(env))
		if err != nil {
			t.Fatal(err)
		}
		if c.BaseURL() != want {
			t.Errorf("%s: %s, want %s", env, c.BaseURL(), want)
		}
	}
}

func TestBaseURLOverridesEnvironment(t *testing.T) {
	c, err := New("k", WithEnvironment(Development), WithBaseURL("http://localhost:4010/"))
	if err != nil {
		t.Fatal(err)
	}
	if c.BaseURL() != "http://localhost:4010" {
		t.Fatalf("base URL %s", c.BaseURL())
	}
}

func TestUnknownEnvironmentIsRejected(t *testing.T) {
	_, err := New("k", WithEnvironment("staging"))
	if err == nil || !strings.Contains(err.Error(), "unknown environment") {
		t.Fatalf("err = %v", err)
	}
}

func TestBaseURLMustBeHTTP(t *testing.T) {
	if _, err := New("k", WithBaseURL("ftp://x")); err == nil {
		t.Fatal("ftp base URL accepted")
	}
}

func TestAPIKeyFromEnvironmentVariable(t *testing.T) {
	t.Setenv(APIKeyEnv, "")
	if _, err := New(""); err == nil || !strings.Contains(err.Error(), "ROAMIFY_API_KEY") {
		t.Fatalf("missing key: err = %v", err)
	}
	f := newFakeServer(t, reply{200, `{"status":"success","data":{"balance":1,"currency":"USD"}}`, nil, 0})
	t.Setenv(APIKeyEnv, "env-key")
	c, err := New("", WithBaseURL(f.URL))
	if err != nil {
		t.Fatal(err)
	}
	if _, err := c.Balance.Get(context.Background()); err != nil {
		t.Fatal(err)
	}
	if got := f.requests[0].Header.Get("Authorization"); got != "Bearer env-key" {
		t.Fatalf("Authorization %q", got)
	}
}

func TestNegativeMaxRetriesIsRejected(t *testing.T) {
	if _, err := New("k", WithMaxRetries(-1)); err == nil {
		t.Fatal("accepted")
	}
}

// --- headers ---

func TestAuthAndUserAgentOnEveryRequestIncludingPublicOnes(t *testing.T) {
	f := newFakeServer(t, reply{200, `{"status":"success","data":"2026-12-15T09:30:00.000Z"}`, nil, 0},
		reply{200, balanceJSON, nil, 0})
	c, _ := newTestClient(t, f)
	ctx := context.Background()
	health, err := c.Health.Check(ctx) // public endpoint
	if err != nil {
		t.Fatal(err)
	}
	if health.GetData().Year() != 2026 {
		t.Errorf("health %v", health.GetData())
	}
	if _, err := c.Balance.Get(ctx); err != nil {
		t.Fatalf("%v", err)
	}
	for _, r := range f.requests {
		if got := r.Header.Get("Authorization"); got != "Bearer test-key" {
			t.Errorf("%s Authorization %q", r.URL.Path, got)
		}
		if got := r.Header.Get("User-Agent"); got != "roamify-go/"+Version {
			t.Errorf("%s User-Agent %q", r.URL.Path, got)
		}
	}
	if Version != "0.2.0" {
		t.Errorf("Version %s", Version)
	}
}

// --- decoding ---

const packagesJSON = `{"status":"success","data":{"packages":[{"id":"japan-esims","countryName":"Japan","countryCode":"JP",
"countrySlug":"japan","region":"Asia","geography":"local","minPrice":5,"maxPrice":20,"image":null,"futureField":{"x":1},
"signals":[{"code":"JP","name":"Japan","networks":["4G","5G"],"carriers":["SoftBank"]}],
"packages":[{"packageId":"esim-japan-7days-1gb-all","package":"1 GB - 7 Days","plan":"data-only","activation":"first-use",
"day":7,"price":5.5,"isUnlimited":false,"dataAmount":1024,"dataUnit":"MB","notes":[],"brandNewField":true}]}]},
"pagination":{"page":1,"pageSize":50,"totalItems":1,"totalPages":1,"hasNextPage":false,"hasPreviousPage":false},
"requestId":"unknown-top-level"}`

func TestDecodesPackagesWithUnknownFields(t *testing.T) {
	f := newFakeServer(t, reply{200, packagesJSON, nil, 0})
	c, _ := newTestClient(t, f)
	res, err := c.Esims.ListPackages(context.Background(), &EsimsListPackagesParams{CountryCode: PtrString("JP"), PageSize: PtrInt32(10)})
	if err != nil {
		t.Fatal(err)
	}
	q := f.requests[0].URL.Query()
	if q.Get("countryCode") != "JP" || q.Get("pageSize") != "10" {
		t.Errorf("query %s", f.requests[0].URL.RawQuery)
	}
	destination := res.GetData().Packages[0]
	if destination.GetCountryCode() != "JP" || destination.GetMaxPrice() != 20 {
		t.Errorf("destination %+v", destination)
	}
	pkg := destination.Packages[0]
	if pkg.GetPackageId() != "esim-japan-7days-1gb-all" || pkg.GetPrice() != 5.5 || pkg.GetDay() != 7 {
		t.Errorf("package %+v", pkg)
	}
	if pkg.AdditionalProperties["brandNewField"] != true {
		t.Errorf("unknown field not kept: %v", pkg.AdditionalProperties)
	}
	if p := res.GetPagination(); p.GetTotalItems() != 1 {
		t.Errorf("pagination %+v", res.GetPagination())
	}
	if res.AdditionalProperties["requestId"] != "unknown-top-level" {
		t.Errorf("top-level unknown field not kept")
	}
}

func TestDecodesOrderAndKeepsTimestampsExact(t *testing.T) {
	f := newFakeServer(t, reply{200, `{"status":"success","data":{"id":"67bb","referenceId":"my-order-42","orderType":"api",
"status":"COMPLETED","total":5,"currency":"USD","createdAt":1731837535,"updatedAt":1731837539,"extra":"x",
"items":[{"esimId":"b060","packageId":"esim-japan-7days-1gb-all","price":5,"currency":"USD"}]}}`, nil, 0})
	c, _ := newTestClient(t, f)
	ref := "my-order-42"
	res, err := c.Orders.Create(context.Background(), CreateEsimOrderRequest{
		Items:       []OrderItemInput{{PackageId: "esim-japan-7days-1gb-all", Quantity: 1}},
		ReferenceId: &ref,
	})
	if err != nil {
		t.Fatal(err)
	}
	order := res.GetData()
	if order.GetReferenceId() != "my-order-42" || order.GetCreatedAt() != 1731837535 || order.Items[0].GetEsimId() != "b060" {
		t.Errorf("order %+v", order)
	}
	if f.requests[0].Method != http.MethodPost || f.requests[0].URL.Path != "/api/esim/order" {
		t.Errorf("request %s %s", f.requests[0].Method, f.requests[0].URL)
	}
}

func TestApplyReturnsDataAsPlainJSON(t *testing.T) {
	f := newFakeServer(t,
		reply{200, `{"status":"success","data":{"id":"e1","iccid":"8988","status":"READY"}}`, nil, 0},
		reply{200, `{"status":"success","data":[{"id":"e1"},{"id":"e2"}]}`, nil, 0})
	c, _ := newTestClient(t, f)
	one, err := c.Esims.Provision(context.Background(), ApplyEsimProfileRequest{EsimId: PtrString("e1")})
	if err != nil {
		t.Fatal(err)
	}
	if m, ok := one.Data.(map[string]interface{}); !ok || m["iccid"] != "8988" {
		t.Errorf("one: %#v", one.Data)
	}
	many, err := c.Esims.Provision(context.Background(), ApplyEsimProfileRequest{ReferenceId: PtrString("r")})
	if err != nil {
		t.Fatal(err)
	}
	if list, ok := many.Data.([]interface{}); !ok || len(list) != 2 {
		t.Errorf("many: %#v", many.Data)
	}
}

// --- errors ---

func asError(t *testing.T, err error) *Error {
	t.Helper()
	var apiErr *Error
	if !errors.As(err, &apiErr) {
		t.Fatalf("error %T %v is not *roamify.Error", err, err)
	}
	return apiErr
}

func TestErrorFormMessageStatusFailed(t *testing.T) {
	f := newFakeServer(t, reply{404, `{"message":"API key not found, please make sure you have provided a valid API key","status":"failed"}`, map[string]string{"X-Request-Id": "abc"}, 0})
	c, _ := newTestClient(t, f)
	_, err := c.Balance.Get(context.Background())
	e := asError(t, err)
	if e.Status != 404 || !strings.HasPrefix(e.Message, "API key not found") || e.Code != "" {
		t.Errorf("%+v", e)
	}
	if e.Headers.Get("X-Request-Id") != "abc" {
		t.Errorf("headers %v", e.Headers)
	}
	if body, ok := e.Body.(map[string]any); !ok || body["status"] != "failed" {
		t.Errorf("body %#v", e.Body)
	}
	if !strings.Contains(e.Error(), "404") {
		t.Errorf("Error() %q", e.Error())
	}
}

func TestErrorFormRefundWithCode(t *testing.T) {
	f := newFakeServer(t, reply{422, `{"message":"The eSIM cannot be refunded","status":"failed","code":"REFUND_NOT_ELIGIBLE",
"reasons":[{"code":"ESIM_ALREADY_REFUNDED","message":"Already refunded"}]}`, nil, 0})
	c, _ := newTestClient(t, f)
	_, err := c.Refunds.Create(context.Background(), CreateRefundRequest{ProductType: "esim", Reason: RefundReason("OTHER")})
	e := asError(t, err)
	if e.Status != 422 || e.Code != "REFUND_NOT_ELIGIBLE" || e.Message != "The eSIM cannot be refunded" {
		t.Errorf("%+v", e)
	}
	reasons := e.Body.(map[string]any)["reasons"].([]any)
	if reasons[0].(map[string]any)["code"] != "ESIM_ALREADY_REFUNDED" {
		t.Errorf("reasons %v", reasons)
	}
	if !strings.Contains(e.Error(), "(REFUND_NOT_ELIGIBLE)") {
		t.Errorf("Error() %q", e.Error())
	}
}

func TestErrorFormValidationError(t *testing.T) {
	f := newFakeServer(t, reply{400, `{"error":"\"packageId\" is required"}`, nil, 0})
	c, _ := newTestClient(t, f)
	_, err := c.Vouchers.Create(context.Background(), CreateVouchersRequest{})
	e := asError(t, err)
	if e.Status != 400 || e.Message != `"packageId" is required` || e.Code != "" {
		t.Errorf("%+v", e)
	}
}

func TestInstantOrderRecoveryIsInBody(t *testing.T) {
	f := newFakeServer(t, reply{400, `{"message":"Package requires a travel date","status":"failed",
"recovery":{"orderId":"o-1","referenceId":"r-1","hint":"apply with startDate"}}`, nil, 0})
	c, _ := newTestClient(t, f)
	_, err := c.Orders.CreateInstant(context.Background(), CreateEsimOrderRequest{Items: []OrderItemInput{{PackageId: "p", Quantity: 1}}})
	e := asError(t, err)
	recovery := e.Body.(map[string]any)["recovery"].(map[string]any)
	if e.Status != 400 || recovery["orderId"] != "o-1" {
		t.Errorf("%+v", e)
	}
}

func TestErrorWithTextBodyUsesHTTPReason(t *testing.T) {
	f := newFakeServer(t, reply{502, `<html>Bad Gateway</html>`, map[string]string{"Content-Type": "text/html"}, 0})
	c, _ := newTestClient(t, f)
	_, err := c.Balance.Get(context.Background())
	e := asError(t, err)
	if e.Status != 502 || e.Message != "Bad Gateway" || e.Body != "<html>Bad Gateway</html>" {
		t.Errorf("%+v", e)
	}
}

func TestNetworkError(t *testing.T) {
	f := newFakeServer(t, reply{200, `{}`, nil, 0})
	address := f.URL
	f.Close()
	c, err := New("k", WithBaseURL(address))
	if err != nil {
		t.Fatal(err)
	}
	_, err = c.Balance.Get(context.Background())
	e := asError(t, err)
	var urlErr *url.Error
	if e.Status != 0 || e.Err == nil || !errors.As(err, &urlErr) {
		t.Errorf("%+v", e)
	}
}

func TestTimeout(t *testing.T) {
	f := newFakeServer(t, reply{200, `{}`, nil, 300 * time.Millisecond})
	c, _ := newTestClient(t, f, WithTimeout(50*time.Millisecond))
	_, err := c.Balance.Get(context.Background())
	e := asError(t, err)
	if e.Status != 0 || !errors.Is(err, context.DeadlineExceeded) {
		t.Errorf("%+v", e)
	}
	// A per-call timeout overrides the client's.
	if _, err := c.Balance.Get(context.Background(), WithRequestTimeout(5*time.Second)); err != nil {
		t.Errorf("per-call timeout: %v", err)
	}
}

// --- named errors ---

var namedErrors = map[string]error{
	"ErrBadRequest": ErrBadRequest, "ErrAuthentication": ErrAuthentication, "ErrPermissionDenied": ErrPermissionDenied,
	"ErrNotFound": ErrNotFound, "ErrConflict": ErrConflict, "ErrUnprocessableEntity": ErrUnprocessableEntity,
	"ErrRateLimit": ErrRateLimit, "ErrInternalServer": ErrInternalServer, "ErrConnection": ErrConnection,
	"ErrTimeout": ErrTimeout,
}

// checkNamed checks that err is a *Error that matches exactly the named errors in want.
func checkNamed(t *testing.T, err error, want ...string) {
	t.Helper()
	asError(t, err) // every named error is still *roamify.Error
	for name, sentinel := range namedErrors {
		expected := false
		for _, w := range want {
			expected = expected || w == name
		}
		if got := errors.Is(err, sentinel); got != expected {
			t.Errorf("errors.Is(%v, %s) = %v, want %v", err, name, got, expected)
		}
	}
}

func TestNamedErrorsByStatus(t *testing.T) {
	cases := []struct {
		name   string
		status int
		body   string
		want   []string
	}{
		{"400", 400, `{"error":"\"packageId\" is required"}`, []string{"ErrBadRequest"}},
		{"401", 401, `{"message":"Unauthorized","status":"failed"}`, []string{"ErrAuthentication"}},
		{"404 api key by message", 404, `{"message":"API key not found, please make sure you have provided a valid API key","status":"failed"}`, []string{"ErrAuthentication"}},
		{"404 api key by message any case", 404, `{"message":"api KEY Not Found","status":"failed"}`, []string{"ErrAuthentication"}},
		{"404 api key by code", 404, `{"message":"Invalid credentials","status":"failed","code":"API_KEY_NOT_FOUND"}`, []string{"ErrAuthentication"}},
		{"403", 403, `{"message":"Forbidden","status":"failed"}`, []string{"ErrPermissionDenied"}},
		{"404", 404, `{"message":"Order not found","status":"failed"}`, []string{"ErrNotFound"}},
		{"409", 409, `{"message":"Already exists","status":"failed"}`, []string{"ErrConflict"}},
		{"422", 422, `{"message":"The eSIM cannot be refunded","status":"failed","code":"REFUND_NOT_ELIGIBLE"}`, []string{"ErrUnprocessableEntity"}},
		{"429", 429, `{"message":"rate limited","status":"failed"}`, []string{"ErrRateLimit"}},
		{"500", 500, `{"error":"boom"}`, []string{"ErrInternalServer"}},
		{"502", 502, `<html>Bad Gateway</html>`, []string{"ErrInternalServer"}},
		{"503", 503, `{"message":"unavailable","status":"failed"}`, []string{"ErrInternalServer"}},
		{"418 unlisted", 418, `{"message":"I'm a teapot","status":"failed"}`, nil},
		{"405 unlisted", 405, `{"message":"Method not allowed","status":"failed"}`, nil},
	}
	for _, tc := range cases {
		t.Run(tc.name, func(t *testing.T) {
			f := newFakeServer(t, reply{tc.status, tc.body, nil, 0})
			c, _ := newTestClient(t, f)
			_, err := c.Balance.Get(context.Background())
			if e := asError(t, err); e.Status != tc.status {
				t.Fatalf("status %d", e.Status)
			}
			checkNamed(t, err, tc.want...)
		})
	}
}

func TestNamedErrorsSurviveWrapping(t *testing.T) {
	f := newFakeServer(t, reply{404, `{"message":"Order not found","status":"failed"}`, nil, 0})
	c, _ := newTestClient(t, f)
	_, err := c.Balance.Get(context.Background())
	wrapped := fmt.Errorf("loading order: %w", err)
	if !errors.Is(wrapped, ErrNotFound) || errors.Is(wrapped, ErrAuthentication) {
		t.Errorf("wrapped %v", wrapped)
	}
	if e := asError(t, wrapped); e.Status != 404 {
		t.Errorf("%+v", e)
	}
}

func TestNetworkErrorIsConnection(t *testing.T) {
	f := newFakeServer(t, reply{200, `{}`, nil, 0})
	address := f.URL
	f.Close()
	c, err := New("k", WithBaseURL(address))
	if err != nil {
		t.Fatal(err)
	}
	_, err = c.Balance.Get(context.Background())
	checkNamed(t, err, "ErrConnection")
	if errors.Unwrap(err) == nil {
		t.Error("Unwrap returned no cause")
	}
}

func TestTimeoutIsTimeoutAndConnection(t *testing.T) {
	f := newFakeServer(t, reply{200, `{}`, nil, 300 * time.Millisecond})
	c, _ := newTestClient(t, f, WithTimeout(50*time.Millisecond))
	_, err := c.Balance.Get(context.Background())
	checkNamed(t, err, "ErrTimeout", "ErrConnection")
	if !errors.Is(err, context.DeadlineExceeded) {
		t.Errorf("cause %v", errors.Unwrap(err))
	}
}

func TestTransportTimeoutIsTimeout(t *testing.T) {
	transport := roundTripFunc(func(r *http.Request) (*http.Response, error) {
		return nil, timeoutError{}
	})
	c, err := New("k", WithBaseURL("http://roamify.test"), WithHTTPClient(&http.Client{Transport: transport}))
	if err != nil {
		t.Fatal(err)
	}
	_, err = c.Balance.Get(context.Background())
	checkNamed(t, err, "ErrTimeout", "ErrConnection")
}

type timeoutError struct{}

func (timeoutError) Error() string   { return "i/o timeout" }
func (timeoutError) Timeout() bool   { return true }
func (timeoutError) Temporary() bool { return true }

func TestCancelledContextIsConnectionNotTimeout(t *testing.T) {
	f := newFakeServer(t, reply{200, `{}`, nil, 0})
	c, _ := newTestClient(t, f)
	ctx, cancel := context.WithCancel(context.Background())
	cancel()
	_, err := c.Balance.Get(ctx)
	checkNamed(t, err, "ErrConnection")
}

func TestNilErrorMatchesNothing(t *testing.T) {
	var e *Error
	if e.Is(ErrNotFound) || (&Error{Status: 404}).Is(nil) {
		t.Error("nil matched")
	}
}

// --- retries ---

const balanceJSON = `{"status":"success","data":{"balance":12.5,"currency":"USD"}}`
const orderJSON = `{"status":"success","data":{"id":"o-1"}}`

func order() CreateEsimOrderRequest {
	return CreateEsimOrderRequest{Items: []OrderItemInput{{PackageId: "p", Quantity: 1}}, ReferenceId: PtrString("ref-1")}
}

func TestRetry429ThenSuccessOnPost(t *testing.T) {
	f := newFakeServer(t, reply{429, `{"message":"rate limited","status":"failed"}`, nil, 0}, reply{200, orderJSON, nil, 0})
	c, waits := newTestClient(t, f, WithMaxRetries(2))
	res, err := c.Orders.Create(context.Background(), order())
	if err != nil {
		t.Fatal(err)
	}
	if res.Data.GetId() != "o-1" || f.count() != 2 || len(*waits) != 1 {
		t.Errorf("attempts %d waits %v", f.count(), *waits)
	}
	if (*waits)[0] != 250*time.Millisecond { // full jitter: 0.5 x 500 ms
		t.Errorf("wait %v", (*waits)[0])
	}
}

func TestRetry503ThenSuccessOnGet(t *testing.T) {
	f := newFakeServer(t, reply{503, `{"message":"unavailable"}`, nil, 0}, reply{503, `{}`, nil, 0}, reply{200, balanceJSON, nil, 0})
	c, waits := newTestClient(t, f, WithMaxRetries(3))
	res, err := c.Balance.Get(context.Background())
	if err != nil {
		t.Fatal(err)
	}
	if res.Data.GetBalance() != 12.5 || f.count() != 3 {
		t.Errorf("attempts %d", f.count())
	}
	if (*waits)[0] != 250*time.Millisecond || (*waits)[1] != 500*time.Millisecond {
		t.Errorf("backoff %v", *waits)
	}
}

func TestNoRetryOf503OnPost(t *testing.T) {
	f := newFakeServer(t, reply{503, `{"message":"unavailable"}`, nil, 0}, reply{200, orderJSON, nil, 0})
	c, _ := newTestClient(t, f, WithMaxRetries(3))
	_, err := c.Orders.Create(context.Background(), order())
	if asError(t, err).Status != 503 || f.count() != 1 {
		t.Errorf("attempts %d", f.count())
	}
}

func TestNoRetryOf500OnPut(t *testing.T) {
	f := newFakeServer(t, reply{500, `{"error":"boom"}`, nil, 0}, reply{200, `{}`, nil, 0})
	c, _ := newTestClient(t, f, WithMaxRetries(3))
	_, err := c.Vouchers.Revoke(context.Background(), "v-1")
	if asError(t, err).Message != "boom" || f.count() != 1 {
		t.Errorf("attempts %d", f.count())
	}
}

func TestNoRetryOf4xx(t *testing.T) {
	f := newFakeServer(t, reply{404, `{"message":"not found"}`, nil, 0}, reply{200, balanceJSON, nil, 0})
	c, _ := newTestClient(t, f, WithMaxRetries(3))
	if _, err := c.Balance.Get(context.Background()); err == nil || f.count() != 1 {
		t.Errorf("attempts %d", f.count())
	}
}

func TestRetryAfterSecondsIsHonouredAndCapped(t *testing.T) {
	f := newFakeServer(t,
		reply{429, `{}`, map[string]string{"Retry-After": "2"}, 0},
		reply{429, `{}`, map[string]string{"Retry-After": "120"}, 0},
		reply{200, balanceJSON, nil, 0})
	c, waits := newTestClient(t, f, WithMaxRetries(5))
	if _, err := c.Balance.Get(context.Background()); err != nil {
		t.Fatal(err)
	}
	if len(*waits) != 2 || (*waits)[0] != 2*time.Second || (*waits)[1] != 30*time.Second {
		t.Errorf("waits %v", *waits)
	}
}

func TestRetryAfterHTTPDate(t *testing.T) {
	now := time.Date(2026, 12, 15, 10, 0, 0, 0, time.UTC)
	f := newFakeServer(t,
		reply{503, `{}`, map[string]string{"Retry-After": now.Add(3 * time.Second).Format(http.TimeFormat)}, 0},
		reply{200, balanceJSON, nil, 0})
	c, waits := newTestClient(t, f, WithMaxRetries(1))
	c.retry.now = func() time.Time { return now }
	if _, err := c.Balance.Get(context.Background()); err != nil {
		t.Fatal(err)
	}
	if len(*waits) != 1 || (*waits)[0] != 3*time.Second {
		t.Errorf("waits %v", *waits)
	}
}

func TestMaxRetriesZeroMeansOneAttempt(t *testing.T) {
	f := newFakeServer(t, reply{503, `{}`, nil, 0}, reply{200, balanceJSON, nil, 0})
	c, waits := newTestClient(t, f) // default: no retries
	_, err := c.Balance.Get(context.Background())
	if asError(t, err).Status != 503 || f.count() != 1 || len(*waits) != 0 {
		t.Errorf("attempts %d", f.count())
	}
	f2 := newFakeServer(t, reply{429, `{}`, nil, 0}, reply{200, orderJSON, nil, 0})
	c2, _ := newTestClient(t, f2, WithMaxRetries(0))
	if _, err := c2.Orders.Create(context.Background(), order()); err == nil || f2.count() != 1 {
		t.Errorf("attempts %d", f2.count())
	}
}

func TestRetriesStopAtMaxRetries(t *testing.T) {
	f := newFakeServer(t, reply{503, `{}`, nil, 0})
	c, _ := newTestClient(t, f, WithMaxRetries(2))
	if _, err := c.Balance.Get(context.Background()); asError(t, err).Status != 503 || f.count() != 3 {
		t.Errorf("attempts %d", f.count())
	}
}

func TestNetworkErrorRetriedOnlyForGet(t *testing.T) {
	var calls int
	var mu sync.Mutex
	transport := roundTripFunc(func(r *http.Request) (*http.Response, error) {
		mu.Lock()
		calls++
		n := calls
		mu.Unlock()
		if n == 1 {
			return nil, errors.New("connection reset")
		}
		return &http.Response{StatusCode: 200, Header: http.Header{"Content-Type": {"application/json"}},
			Body: http.NoBody, Request: r}, nil
	})
	newClient := func() (*Client, *[]time.Duration) {
		c, err := New("k", WithBaseURL("http://roamify.test"), WithMaxRetries(2), WithHTTPClient(&http.Client{Transport: transport}))
		if err != nil {
			t.Fatal(err)
		}
		var waits []time.Duration
		c.retry.sleep = func(_ context.Context, d time.Duration) error { waits = append(waits, d); return nil }
		return c, &waits
	}
	c, _ := newClient()
	if _, err := c.Balance.Get(context.Background()); err != nil || calls != 2 {
		t.Errorf("GET: err %v calls %d", err, calls)
	}
	calls = 0
	c, _ = newClient()
	_, err := c.Orders.Create(context.Background(), order())
	if asError(t, err).Status != 0 || calls != 1 {
		t.Errorf("POST: err %v calls %d", err, calls)
	}
}

func TestBackoffIsCappedAt30Seconds(t *testing.T) {
	p := retryPolicy{random: func() float64 { return 0.999999 }, now: time.Now}
	if d := p.delay(1, http.Header{}); d >= 500*time.Millisecond || d < 499*time.Millisecond {
		t.Errorf("retry 1: %v", d)
	}
	if d := p.delay(20, http.Header{}); d > 30*time.Second || d < 29*time.Second {
		t.Errorf("retry 20: %v", d)
	}
}

type roundTripFunc func(*http.Request) (*http.Response, error)

func (f roundTripFunc) RoundTrip(r *http.Request) (*http.Response, error) { return f(r) }
