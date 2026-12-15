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
    /// <summary>Affiliate package catalog. Reached through <see cref="RoamifyClient.Affiliate"/>.</summary>
    public sealed class AffiliateResource
    {
        private readonly RoamifyHttp _http;

        internal AffiliateResource(RoamifyHttp http)
        {
            _http = http;
        }

        /// <summary>List packages with your affiliate referral links (<c>GET /api/esim/{partnerSlug}/packages</c>, operation <c>getAffiliatePackages</c>).</summary>
        /// <param name="partnerSlug">Your dedicated unique name, assigned when you are onboarded.</param>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<AffiliatePackagesResponse> ListLinksAsync(string partnerSlug, AffiliateListLinksQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<AffiliatePackagesResponse>(HttpMethod.Get, "/api/esim/" + RoamifyHttp.EscapePath(partnerSlug, nameof(partnerSlug)) + "/packages", query, null, options, cancellationToken);
    }
}
