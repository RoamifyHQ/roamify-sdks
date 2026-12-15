// Hand-written (listed in .openapi-generator-ignore): the Roamify client, its options and the request loop every
// facade method in resources.go goes through.

package roamify

import (
	"context"
	"errors"
	"fmt"
	"net/http"
	"os"
	"strings"
	"time"
)

// Version is the version of this SDK. It is sent in the User-Agent header as roamify-go/<Version>.
const Version = "0.1.0"

// Environment is a Roamify environment: Production (the default) or Development.
// An access token works only in the environment that issued it.
type Environment string

const (
	// Production is https://api.getroamify.com, the default.
	Production Environment = "production"
	// Development is https://api-dev.getroamify.com.
	Development Environment = "development"
)

// The base URLs of the two environments.
const (
	ProductionURL  = "https://api.getroamify.com"
	DevelopmentURL = "https://api-dev.getroamify.com"
)

// APIKeyEnv is the environment variable New reads when it is given an empty API key.
const APIKeyEnv = "ROAMIFY_API_KEY"

// DefaultTimeout is the per-request timeout when WithTimeout is not given. Instant orders can take a while.
const DefaultTimeout = 60 * time.Second

var environmentURLs = map[Environment]string{Production: ProductionURL, Development: DevelopmentURL}

// Client is the Roamify partner API client. Make one with New and share it: it is safe for concurrent use.
//
//	client, err := roamify.New("") // reads ROAMIFY_API_KEY
//	packages, err := client.Esims.ListPackages(ctx, &roamify.EsimsListPackagesParams{CountryCode: roamify.PtrString("JP")})
type Client struct {
	Health        *HealthResource
	Esims         *EsimsResource
	Orders        *OrdersResource
	Balance       *BalanceResource
	Vouchers      *VouchersResource
	Refunds       *RefundsResource
	Insurance     *InsuranceResource
	ExchangeRates *ExchangeRatesResource
	Affiliate     *AffiliateResource

	api        *APIClient
	baseURL    string
	maxRetries int
	timeout    time.Duration
	retry      retryPolicy
}

// Option configures New.
type Option func(*settings)

type settings struct {
	environment Environment
	baseURL     string
	maxRetries  int
	timeout     time.Duration
	httpClient  *http.Client
}

// WithEnvironment picks the environment: Production (the default) or Development.
func WithEnvironment(environment Environment) Option {
	return func(s *settings) { s.environment = environment }
}

// WithBaseURL sends requests to this URL (a proxy or a mock server) instead of the environment's. It wins over
// WithEnvironment.
func WithBaseURL(baseURL string) Option {
	return func(s *settings) { s.baseURL = baseURL }
}

// WithMaxRetries sets how many times a failed request may be retried. The default is 0: no retries. A 429 is retried for
// every method; a network error or a 500, 502, 503 or 504 only for GET, because sending a POST or PUT again can create a
// second order, voucher batch or policy.
func WithMaxRetries(maxRetries int) Option {
	return func(s *settings) { s.maxRetries = maxRetries }
}

// WithTimeout sets the timeout of each request (each attempt, when retries are on). The default is 60 seconds.
func WithTimeout(timeout time.Duration) Option {
	return func(s *settings) { s.timeout = timeout }
}

// WithHTTPClient sends the requests with this client instead of a new http.Client (for a proxy, custom TLS or tests).
// The client's own Timeout, if any, still applies on top of WithTimeout.
func WithHTTPClient(client *http.Client) Option {
	return func(s *settings) { s.httpClient = client }
}

// New returns a client for the Roamify partner API. apiKey is the access token from the Partner Portal; when it is
// empty, New reads the ROAMIFY_API_KEY environment variable, and fails when that is empty too.
//
//	client, err := roamify.New("your-token", roamify.WithEnvironment(roamify.Development))
func New(apiKey string, opts ...Option) (*Client, error) {
	s := settings{environment: Production, timeout: DefaultTimeout}
	for _, opt := range opts {
		if opt != nil {
			opt(&s)
		}
	}
	if apiKey == "" {
		apiKey = os.Getenv(APIKeyEnv)
	}
	if strings.TrimSpace(apiKey) == "" {
		return nil, errors.New(`roamify: missing API key: pass it to roamify.New("your-token") or set ROAMIFY_API_KEY`)
	}
	baseURL, known := environmentURLs[s.environment]
	if !known {
		return nil, fmt.Errorf("roamify: unknown environment %q: use roamify.Production or roamify.Development, or WithBaseURL", s.environment)
	}
	if s.baseURL != "" {
		baseURL = s.baseURL
	}
	baseURL = strings.TrimRight(baseURL, "/")
	if !strings.HasPrefix(baseURL, "http://") && !strings.HasPrefix(baseURL, "https://") {
		return nil, fmt.Errorf("roamify: base URL %q must start with http:// or https://", baseURL)
	}
	if s.maxRetries < 0 {
		return nil, errors.New("roamify: WithMaxRetries needs 0 or more")
	}
	if s.timeout < 0 {
		return nil, errors.New("roamify: WithTimeout needs 0 (no timeout) or more")
	}
	httpClient := s.httpClient
	if httpClient == nil {
		httpClient = &http.Client{}
	}

	cfg := NewConfiguration()
	cfg.Servers = ServerConfigurations{{URL: baseURL, Description: "Roamify API"}}
	cfg.OperationServers = nil
	cfg.HTTPClient = httpClient
	cfg.UserAgent = "roamify-go/" + Version
	// Sent on every request, the public endpoints included (the API ignores it there).
	cfg.AddDefaultHeader("Authorization", "Bearer "+apiKey)

	c := &Client{
		api:        NewAPIClient(cfg),
		baseURL:    baseURL,
		maxRetries: s.maxRetries,
		timeout:    s.timeout,
		retry:      defaultRetryPolicy(),
	}
	c.Health = &HealthResource{c}
	c.Esims = &EsimsResource{c}
	c.Orders = &OrdersResource{c}
	c.Balance = &BalanceResource{c}
	c.Vouchers = &VouchersResource{c}
	c.Refunds = &RefundsResource{c}
	c.Insurance = &InsuranceResource{c}
	c.ExchangeRates = &ExchangeRatesResource{c}
	c.Affiliate = &AffiliateResource{c}
	return c, nil
}

// BaseURL returns the URL the client sends requests to.
func (c *Client) BaseURL() string { return c.baseURL }

// RequestOption configures one call.
type RequestOption func(*requestSettings)

type requestSettings struct {
	timeout    time.Duration
	hasTimeout bool
}

// WithRequestTimeout overrides the client's timeout for one call (each attempt, when retries are on). Zero means none.
func WithRequestTimeout(timeout time.Duration) RequestOption {
	return func(s *requestSettings) { s.timeout, s.hasTimeout = timeout, true }
}

// call runs one operation: it applies the timeout, retries as the contract allows and turns every failure into *Error.
func call[T any](ctx context.Context, c *Client, method string, opts []RequestOption, do func(context.Context) (*T, *http.Response, error)) (*T, error) {
	if ctx == nil {
		ctx = context.Background()
	}
	rs := requestSettings{timeout: c.timeout}
	for _, opt := range opts {
		if opt != nil {
			opt(&rs)
		}
	}
	for attempt := 0; ; attempt++ {
		attemptCtx, cancel := ctx, context.CancelFunc(func() {})
		if rs.timeout > 0 {
			attemptCtx, cancel = context.WithTimeout(ctx, rs.timeout)
		}
		result, resp, err := do(attemptCtx)
		cancel()
		if err == nil && resp != nil && resp.StatusCode < 300 {
			return result, nil
		}
		apiErr := toError(resp, err)
		if attempt >= c.maxRetries || ctx.Err() != nil || !shouldRetry(method, apiErr) {
			return nil, apiErr
		}
		if serr := c.retry.sleep(ctx, c.retry.delay(attempt+1, apiErr.Headers)); serr != nil {
			return nil, apiErr
		}
	}
}
