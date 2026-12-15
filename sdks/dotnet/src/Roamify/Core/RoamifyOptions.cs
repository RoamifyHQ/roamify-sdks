// Hand-written (listed in .openapi-generator-ignore).
#nullable enable
using System;
using System.Net.Http;

namespace Roamify
{
    /// <summary>The API environment a client talks to. An access token works only in the environment that issued it.</summary>
    public enum RoamifyEnvironment
    {
        /// <summary><c>https://api.getroamify.com</c> (the default).</summary>
        Production = 0,

        /// <summary><c>https://api-dev.getroamify.com</c>.</summary>
        Development = 1,
    }

    /// <summary>Base URLs of the <see cref="RoamifyEnvironment"/> values.</summary>
    public static class RoamifyEnvironments
    {
        /// <summary>Base URL of <see cref="RoamifyEnvironment.Production"/>.</summary>
        public const string ProductionUrl = "https://api.getroamify.com";

        /// <summary>Base URL of <see cref="RoamifyEnvironment.Development"/>.</summary>
        public const string DevelopmentUrl = "https://api-dev.getroamify.com";

        /// <summary>Returns the base URL of an environment.</summary>
        /// <exception cref="ArgumentOutOfRangeException">The value is not a known environment.</exception>
        public static string BaseUrl(RoamifyEnvironment environment) => environment switch
        {
            RoamifyEnvironment.Production => ProductionUrl,
            RoamifyEnvironment.Development => DevelopmentUrl,
            _ => throw new ArgumentOutOfRangeException(nameof(environment), environment,
                "Unknown Roamify environment. Use RoamifyEnvironment.Production or RoamifyEnvironment.Development, or set BaseUrl."),
        };
    }

    /// <summary>Options of a <see cref="RoamifyClient"/>.</summary>
    public sealed class RoamifyOptions
    {
        /// <summary>The Partner Portal access token. Default: the <c>ROAMIFY_API_KEY</c> environment variable.</summary>
        public string? ApiKey { get; set; }

        /// <summary>The environment. Default: <see cref="RoamifyEnvironment.Production"/>.</summary>
        public RoamifyEnvironment Environment { get; set; } = RoamifyEnvironment.Production;

        /// <summary>Overrides the environment's base URL (a proxy or a mock server). Wins over <see cref="Environment"/>.</summary>
        public string? BaseUrl { get; set; }

        /// <summary>
        /// Retries after a failed attempt. Default 0 (no retries). <c>429</c> is retried for every method;
        /// network errors and <c>500</c>, <c>502</c>, <c>503</c>, <c>504</c> only for <c>GET</c>.
        /// </summary>
        public int MaxRetries { get; set; }

        /// <summary>Per-request timeout. Default 60 seconds.</summary>
        public TimeSpan Timeout { get; set; } = TimeSpan.FromSeconds(60);

        /// <summary>
        /// The handler the client sends requests through (for tests and proxies). The client does not dispose it.
        /// Ignored when <see cref="HttpClient"/> is set.
        /// </summary>
        public HttpMessageHandler? HttpMessageHandler { get; set; }

        /// <summary>
        /// An HttpClient to send requests with. The client does not dispose it, and does not change its settings;
        /// <see cref="Timeout"/> is applied per request.
        /// </summary>
        public HttpClient? HttpClient { get; set; }
    }

    /// <summary>Options of one call.</summary>
    public sealed class RequestOptions
    {
        /// <summary>Overrides <see cref="RoamifyOptions.Timeout"/> for this call.</summary>
        public TimeSpan? Timeout { get; set; }
    }
}
