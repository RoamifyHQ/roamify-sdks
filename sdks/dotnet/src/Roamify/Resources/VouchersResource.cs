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
    /// <summary>eSIM vouchers. Reached through <see cref="RoamifyClient.Vouchers"/>.</summary>
    public sealed class VouchersResource
    {
        private readonly RoamifyHttp _http;

        internal VouchersResource(RoamifyHttp http)
        {
            _http = http;
        }

        /// <summary>Create vouchers (<c>POST /api/esim/vouchers</c>, operation <c>createVouchers</c>).</summary>
        /// <param name="body">The request body as the generated model.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<CreateVouchersResponse> CreateAsync(CreateVouchersRequest body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<CreateVouchersResponse>(HttpMethod.Post, "/api/esim/vouchers", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Create vouchers (<c>POST /api/esim/vouchers</c>, operation <c>createVouchers</c>).</summary>
        /// <param name="body">The request body as a plain JSON object with the fields of <see cref="CreateVouchersRequest"/>.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<CreateVouchersResponse> CreateAsync(IDictionary<string, object?> body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<CreateVouchersResponse>(HttpMethod.Post, "/api/esim/vouchers", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Get vouchers (<c>GET /api/esim/vouchers</c>, operation <c>listVouchers</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<VouchersResponse> ListAsync(VouchersListQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<VouchersResponse>(HttpMethod.Get, "/api/esim/vouchers", query, null, options, cancellationToken);

        /// <summary>Get voucher (<c>GET /api/esim/voucher/{voucherId}</c>, operation <c>getVoucher</c>).</summary>
        /// <param name="voucherId">The ID of the voucher, as returned in the voucher's id field.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<VoucherResponse> GetAsync(string voucherId, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<VoucherResponse>(HttpMethod.Get, "/api/esim/voucher/" + RoamifyHttp.EscapePath(voucherId, nameof(voucherId)), null, null, options, cancellationToken);

        /// <summary>Get voucher by code (<c>GET /api/esim/voucher/code/{code}</c>, operation <c>getVoucherByCode</c>).</summary>
        /// <param name="code">The voucher code.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<VoucherResponse> GetByCodeAsync(string code, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<VoucherResponse>(HttpMethod.Get, "/api/esim/voucher/code/" + RoamifyHttp.EscapePath(code, nameof(code)), null, null, options, cancellationToken);

        /// <summary>Revoke voucher (<c>PUT /api/esim/voucher/{voucherId}/revoke</c>, operation <c>revokeVoucher</c>).</summary>
        /// <param name="voucherId">The ID of the voucher to revoke.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<RevokeVoucherResponse> RevokeAsync(string voucherId, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<RevokeVoucherResponse>(HttpMethod.Put, "/api/esim/voucher/" + RoamifyHttp.EscapePath(voucherId, nameof(voucherId)) + "/revoke", null, null, options, cancellationToken);
    }
}
