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
    /// <summary>Account balance. Reached through <see cref="RoamifyClient.Balance"/>.</summary>
    public sealed class BalanceResource
    {
        private readonly RoamifyHttp _http;

        internal BalanceResource(RoamifyHttp http)
        {
            _http = http;
        }

        /// <summary>Get account balance (<c>GET /api/balance</c>, operation <c>getBalance</c>).</summary>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<BalanceResponse> GetAsync(CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<BalanceResponse>(HttpMethod.Get, "/api/balance", null, null, options, cancellationToken);
    }
}
