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
    /// <summary>Refund requests. Reached through <see cref="RoamifyClient.Refunds"/>.</summary>
    public sealed class RefundsResource
    {
        private readonly RoamifyHttp _http;

        internal RefundsResource(RoamifyHttp http)
        {
            _http = http;
        }

        /// <summary>Create a refund request (<c>POST /api/refund</c>, operation <c>createRefundRequest</c>).</summary>
        /// <param name="body">The request body as the generated model.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<CreateRefundResponse> CreateAsync(CreateRefundRequest body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<CreateRefundResponse>(HttpMethod.Post, "/api/refund", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Create a refund request (<c>POST /api/refund</c>, operation <c>createRefundRequest</c>).</summary>
        /// <param name="body">The request body as a plain JSON object with the fields of <see cref="CreateRefundRequest"/>.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<CreateRefundResponse> CreateAsync(IDictionary<string, object?> body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<CreateRefundResponse>(HttpMethod.Post, "/api/refund", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Create refund requests in bulk (<c>POST /api/refund/bulk</c>, operation <c>createBulkRefundRequests</c>).</summary>
        /// <param name="body">The request body as the generated model.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<BulkRefundResponse> CreateBulkAsync(CreateBulkRefundRequest body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<BulkRefundResponse>(HttpMethod.Post, "/api/refund/bulk", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Create refund requests in bulk (<c>POST /api/refund/bulk</c>, operation <c>createBulkRefundRequests</c>).</summary>
        /// <param name="body">The request body as a plain JSON object with the fields of <see cref="CreateBulkRefundRequest"/>.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<BulkRefundResponse> CreateBulkAsync(IDictionary<string, object?> body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<BulkRefundResponse>(HttpMethod.Post, "/api/refund/bulk", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Get a refund request (<c>GET /api/refund</c>, operation <c>getRefundRequest</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<RefundRequestResponse> GetAsync(RefundsGetQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<RefundRequestResponse>(HttpMethod.Get, "/api/refund", query, null, options, cancellationToken);

        /// <summary>List refund requests (<c>GET /api/refunds</c>, operation <c>listRefundRequests</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<RefundRequestsResponse> ListAsync(RefundsListQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<RefundRequestsResponse>(HttpMethod.Get, "/api/refunds", query, null, options, cancellationToken);

        /// <summary>Cancel a refund request (<c>PUT /api/refund/{refundId}/cancel</c>, operation <c>cancelRefundRequest</c>).</summary>
        /// <param name="refundId">The ID of the refund request.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<RefundRequestResponse> CancelAsync(string refundId, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<RefundRequestResponse>(HttpMethod.Put, "/api/refund/" + RoamifyHttp.EscapePath(refundId, nameof(refundId)) + "/cancel", null, null, options, cancellationToken);
    }
}
