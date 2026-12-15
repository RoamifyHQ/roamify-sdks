// Hand-written (listed in .openapi-generator-ignore).
#nullable enable
using System;
using System.Net.Http;

namespace Roamify
{
    /// <summary>
    /// Client of the Roamify partner API. One instance per access token; it is thread-safe and meant to be reused.
    /// </summary>
    /// <example>
    /// <code>
    /// using var roamify = new RoamifyClient(new RoamifyOptions { ApiKey = "..." });
    /// var packages = await roamify.Esims.ListPackagesAsync(new EsimsListPackagesQuery { CountryCode = "JP" });
    /// </code>
    /// </example>
    public sealed class RoamifyClient : IDisposable
    {
        /// <summary>The SDK version, also sent in the User-Agent.</summary>
        public const string Version = "0.1.0";

        /// <summary>The environment variable read when <see cref="RoamifyOptions.ApiKey"/> is not set.</summary>
        public const string ApiKeyEnvironmentVariable = "ROAMIFY_API_KEY";

        private readonly RoamifyHttp _http;

        /// <summary>Creates a client for the production environment with this access token.</summary>
        public RoamifyClient(string apiKey)
            : this(new RoamifyOptions { ApiKey = apiKey })
        {
        }

        /// <summary>Creates a client.</summary>
        /// <exception cref="ArgumentException">No API key was given and <c>ROAMIFY_API_KEY</c> is not set, or an option is invalid.</exception>
        public RoamifyClient(RoamifyOptions? options = null)
        {
            options ??= new RoamifyOptions();

            string? apiKey = options.ApiKey;
            if (string.IsNullOrWhiteSpace(apiKey))
            {
                apiKey = System.Environment.GetEnvironmentVariable(ApiKeyEnvironmentVariable);
            }

            if (string.IsNullOrWhiteSpace(apiKey))
            {
                throw new ArgumentException(
                    "Missing Roamify API key: set RoamifyOptions.ApiKey or the ROAMIFY_API_KEY environment variable " +
                    "(the access token from the Partner Portal).",
                    nameof(options));
            }

            string baseUrl = string.IsNullOrWhiteSpace(options.BaseUrl)
                ? RoamifyEnvironments.BaseUrl(options.Environment)
                : options.BaseUrl!;
            if (!Uri.TryCreate(baseUrl, UriKind.Absolute, out var parsed) ||
                (parsed.Scheme != Uri.UriSchemeHttp && parsed.Scheme != Uri.UriSchemeHttps))
            {
                throw new ArgumentException($"BaseUrl must be an absolute http(s) URL, got '{baseUrl}'.", nameof(options));
            }

            if (options.MaxRetries < 0)
            {
                throw new ArgumentException("MaxRetries must be 0 or more.", nameof(options));
            }

            if (options.Timeout <= TimeSpan.Zero && options.Timeout != System.Threading.Timeout.InfiniteTimeSpan)
            {
                throw new ArgumentException("Timeout must be positive.", nameof(options));
            }

            Environment = options.Environment;
            BaseUrl = baseUrl.TrimEnd('/');
            _http = new RoamifyHttp(apiKey!.Trim(), BaseUrl, options);

            Health = new HealthResource(_http);
            Esims = new EsimsResource(_http);
            Orders = new OrdersResource(_http);
            Balance = new BalanceResource(_http);
            Vouchers = new VouchersResource(_http);
            Refunds = new RefundsResource(_http);
            Insurance = new InsuranceResource(_http);
            ExchangeRates = new ExchangeRatesResource(_http);
            Affiliate = new AffiliateResource(_http);
        }

        /// <summary>The environment chosen in the options (ignored when <see cref="RoamifyOptions.BaseUrl"/> is set).</summary>
        public RoamifyEnvironment Environment { get; }

        /// <summary>The base URL every request goes to, without a trailing slash.</summary>
        public string BaseUrl { get; }

        /// <summary>API health check.</summary>
        public HealthResource Health { get; }

        /// <summary>eSIM catalog, profiles, usage, top-up packages, SMS, links and events.</summary>
        public EsimsResource Esims { get; }

        /// <summary>eSIM orders and top-up orders.</summary>
        public OrdersResource Orders { get; }

        /// <summary>Account balance.</summary>
        public BalanceResource Balance { get; }

        /// <summary>eSIM vouchers.</summary>
        public VouchersResource Vouchers { get; }

        /// <summary>Refund requests.</summary>
        public RefundsResource Refunds { get; }

        /// <summary>Travel insurance catalog, orders and policies.</summary>
        public InsuranceResource Insurance { get; }

        /// <summary>Currencies and exchange rates.</summary>
        public ExchangeRatesResource ExchangeRates { get; }

        /// <summary>Affiliate package catalog.</summary>
        public AffiliateResource Affiliate { get; }

        internal RoamifyHttp Http => _http;

        /// <summary>Releases the HttpClient the client created (a client or handler you passed in is not disposed).</summary>
        public void Dispose() => _http.Dispose();
    }
}
