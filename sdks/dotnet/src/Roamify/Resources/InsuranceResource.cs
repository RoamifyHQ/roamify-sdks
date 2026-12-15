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
    /// <summary>Travel insurance catalog, orders and policies. Reached through <see cref="RoamifyClient.Insurance"/>.</summary>
    public sealed class InsuranceResource
    {
        private readonly RoamifyHttp _http;

        internal InsuranceResource(RoamifyHttp http)
        {
            _http = http;
        }

        /// <summary>Get insurance countries (<c>GET /api/insurance/countries</c>, operation <c>getInsuranceCountries</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<InsuranceCountriesResponse> ListCountriesAsync(InsuranceListCountriesQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<InsuranceCountriesResponse>(HttpMethod.Get, "/api/insurance/countries", query, null, options, cancellationToken);

        /// <summary>Get insurance packages (<c>GET /api/insurance/packages</c>, operation <c>getInsurancePackages</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<InsurancePackagesResponse> ListPackagesAsync(InsuranceListPackagesQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<InsurancePackagesResponse>(HttpMethod.Get, "/api/insurance/packages", query, null, options, cancellationToken);

        /// <summary>Get a single insurance package (<c>GET /api/insurance/package</c>, operation <c>getInsurancePackage</c>).</summary>
        /// <param name="query">Query parameters (required).</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<InsurancePackageResponse> GetPackageAsync(InsuranceGetPackageQuery query, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<InsurancePackageResponse>(HttpMethod.Get, "/api/insurance/package", RoamifyHttp.Require(query, nameof(query)), null, options, cancellationToken);

        /// <summary>Create insurance order (<c>POST /api/insurance/order</c>, operation <c>createInsuranceOrder</c>).</summary>
        /// <param name="body">The request body as the generated model.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<InsuranceOrderResponse> CreateOrderAsync(CreateInsuranceOrderRequest body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<InsuranceOrderResponse>(HttpMethod.Post, "/api/insurance/order", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Create insurance order (<c>POST /api/insurance/order</c>, operation <c>createInsuranceOrder</c>).</summary>
        /// <param name="body">The request body as a plain JSON object with the fields of <see cref="CreateInsuranceOrderRequest"/>.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<InsuranceOrderResponse> CreateOrderAsync(IDictionary<string, object?> body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<InsuranceOrderResponse>(HttpMethod.Post, "/api/insurance/order", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Get insurance order (<c>GET /api/insurance/order</c>, operation <c>getInsuranceOrder</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<InsuranceOrderResponse> GetOrderAsync(InsuranceGetOrderQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<InsuranceOrderResponse>(HttpMethod.Get, "/api/insurance/order", query, null, options, cancellationToken);

        /// <summary>Get insurance orders (<c>GET /api/insurance/orders</c>, operation <c>listInsuranceOrders</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<InsuranceOrdersResponse> ListOrdersAsync(InsuranceListOrdersQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<InsuranceOrdersResponse>(HttpMethod.Get, "/api/insurance/orders", query, null, options, cancellationToken);

        /// <summary>Issue a reserved insurance policy to a named traveller (<c>POST /api/insurance/apply</c>, operation <c>applyInsurance</c>).</summary>
        /// <param name="body">The request body as the generated model.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<InsurancePolicyResponse> IssuePolicyAsync(ApplyInsuranceRequest body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<InsurancePolicyResponse>(HttpMethod.Post, "/api/insurance/apply", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Issue a reserved insurance policy to a named traveller (<c>POST /api/insurance/apply</c>, operation <c>applyInsurance</c>).</summary>
        /// <param name="body">The request body as a plain JSON object with the fields of <see cref="ApplyInsuranceRequest"/>.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<InsurancePolicyResponse> IssuePolicyAsync(IDictionary<string, object?> body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<InsurancePolicyResponse>(HttpMethod.Post, "/api/insurance/apply", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Get insurance policy (<c>GET /api/insurance/policy</c>, operation <c>getInsurancePolicy</c>).</summary>
        /// <param name="query">Query parameters (required).</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<InsurancePolicyResponse> GetPolicyAsync(InsuranceGetPolicyQuery query, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<InsurancePolicyResponse>(HttpMethod.Get, "/api/insurance/policy", RoamifyHttp.Require(query, nameof(query)), null, options, cancellationToken);

        /// <summary>Get insurance policies (<c>GET /api/insurance/policies</c>, operation <c>listInsurancePolicies</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<InsurancePoliciesResponse> ListPoliciesAsync(InsuranceListPoliciesQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<InsurancePoliciesResponse>(HttpMethod.Get, "/api/insurance/policies", query, null, options, cancellationToken);
    }
}
