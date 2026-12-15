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
    /// <summary>eSIM orders and top-up orders. Reached through <see cref="RoamifyClient.Orders"/>.</summary>
    public sealed class OrdersResource
    {
        private readonly RoamifyHttp _http;

        internal OrdersResource(RoamifyHttp http)
        {
            _http = http;
        }

        /// <summary>Create eSIM order (<c>POST /api/esim/order</c>, operation <c>createEsimOrder</c>).</summary>
        /// <param name="body">The request body as the generated model.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimOrderResponse> CreateAsync(CreateEsimOrderRequest body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimOrderResponse>(HttpMethod.Post, "/api/esim/order", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Create eSIM order (<c>POST /api/esim/order</c>, operation <c>createEsimOrder</c>).</summary>
        /// <param name="body">The request body as a plain JSON object with the fields of <see cref="CreateEsimOrderRequest"/>.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimOrderResponse> CreateAsync(IDictionary<string, object?> body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimOrderResponse>(HttpMethod.Post, "/api/esim/order", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Create instant eSIM order (<c>POST /api/esim/order/instant</c>, operation <c>createInstantEsimOrder</c>).</summary>
        /// <param name="body">The request body as the generated model.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<InstantEsimOrderResponse> CreateInstantAsync(CreateEsimOrderRequest body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<InstantEsimOrderResponse>(HttpMethod.Post, "/api/esim/order/instant", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Create instant eSIM order (<c>POST /api/esim/order/instant</c>, operation <c>createInstantEsimOrder</c>).</summary>
        /// <param name="body">The request body as a plain JSON object with the fields of <see cref="CreateEsimOrderRequest"/>.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<InstantEsimOrderResponse> CreateInstantAsync(IDictionary<string, object?> body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<InstantEsimOrderResponse>(HttpMethod.Post, "/api/esim/order/instant", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Create top-up order (<c>POST /api/esim/order/topup</c>, operation <c>createTopUpOrder</c>).</summary>
        /// <param name="body">The request body as the generated model.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimOrderResponse> CreateTopUpAsync(CreateTopUpOrderRequest body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimOrderResponse>(HttpMethod.Post, "/api/esim/order/topup", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Create top-up order (<c>POST /api/esim/order/topup</c>, operation <c>createTopUpOrder</c>).</summary>
        /// <param name="body">The request body as a plain JSON object with the fields of <see cref="CreateTopUpOrderRequest"/>.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimOrderResponse> CreateTopUpAsync(IDictionary<string, object?> body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimOrderResponse>(HttpMethod.Post, "/api/esim/order/topup", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Get eSIM order (<c>GET /api/esim/order</c>, operation <c>getEsimOrder</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimOrderResponse> GetAsync(OrdersGetQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimOrderResponse>(HttpMethod.Get, "/api/esim/order", query, null, options, cancellationToken);

        /// <summary>Get eSIM orders (<c>GET /api/esim/orders</c>, operation <c>listEsimOrders</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimOrdersResponse> ListAsync(OrdersListQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimOrdersResponse>(HttpMethod.Get, "/api/esim/orders", query, null, options, cancellationToken);
    }
}
