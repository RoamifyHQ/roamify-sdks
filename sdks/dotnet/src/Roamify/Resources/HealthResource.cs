// Hand-written facade (listed in .openapi-generator-ignore). Methods follow spec/names.json.
#nullable enable
using System;
using System.Collections.Generic;
using System.Net.Http;
using System.Threading;
using System.Threading.Tasks;
using Roamify.Model;

namespace Roamify
{
    /// <summary>API health check. Reached through <see cref="RoamifyClient.Health"/>.</summary>
    public sealed class HealthResource
    {
        private readonly RoamifyHttp _http;

        internal HealthResource(RoamifyHttp http)
        {
            _http = http;
        }

        /// <summary>Check API health (<c>GET /api/health</c>, operation <c>getHealth</c>).</summary>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<HealthResponse> CheckAsync(CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<HealthResponse>(HttpMethod.Get, "/api/health", null, null, options, cancellationToken);
    }
}
