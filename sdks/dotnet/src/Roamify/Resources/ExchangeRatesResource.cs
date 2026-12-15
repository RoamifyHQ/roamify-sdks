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
    /// <summary>Currencies and exchange rates. Reached through <see cref="RoamifyClient.ExchangeRates"/>.</summary>
    public sealed class ExchangeRatesResource
    {
        private readonly RoamifyHttp _http;

        internal ExchangeRatesResource(RoamifyHttp http)
        {
            _http = http;
        }

        /// <summary>Get supported currencies (<c>GET /api/currencies</c>, operation <c>getCurrencies</c>).</summary>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<CurrenciesResponse> ListCurrenciesAsync(CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<CurrenciesResponse>(HttpMethod.Get, "/api/currencies", null, null, options, cancellationToken);

        /// <summary>Get exchange rates (<c>GET /api/rates</c>, operation <c>getExchangeRates</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<ExchangeRatesResponse> GetAsync(ExchangeRatesGetQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<ExchangeRatesResponse>(HttpMethod.Get, "/api/rates", query, null, options, cancellationToken);
    }
}
