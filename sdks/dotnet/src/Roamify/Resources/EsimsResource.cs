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
    /// <summary>eSIM catalog, profiles, usage, top-up packages, SMS, installation guide links and events. Reached through <see cref="RoamifyClient.Esims"/>.</summary>
    public sealed class EsimsResource
    {
        private readonly RoamifyHttp _http;

        internal EsimsResource(RoamifyHttp http)
        {
            _http = http;
        }

        /// <summary>Get eSIM supported countries (<c>GET /api/esim/countries</c>, operation <c>getEsimCountries</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimCountriesResponse> ListCountriesAsync(EsimsListCountriesQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimCountriesResponse>(HttpMethod.Get, "/api/esim/countries", query, null, options, cancellationToken);

        /// <summary>Get eSIM packages (<c>GET /api/esim/packages</c>, operation <c>getEsimPackages</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimPackagesResponse> ListPackagesAsync(EsimsListPackagesQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimPackagesResponse>(HttpMethod.Get, "/api/esim/packages", query, null, options, cancellationToken);

        /// <summary>Get eSIM compatible devices (<c>GET /api/compatible-devices</c>, operation <c>getCompatibleDevices</c>).</summary>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<CompatibleDevicesResponse> ListDevicesAsync(CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<CompatibleDevicesResponse>(HttpMethod.Get, "/api/compatible-devices", null, null, options, cancellationToken);

        /// <summary>Provision an eSIM profile (<c>POST /api/esim/apply</c>, operation <c>applyEsimProfile</c>).</summary>
        /// <param name="body">The request body as the generated model.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<ApplyEsimProfileResponse> ProvisionAsync(ApplyEsimProfileRequest body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<ApplyEsimProfileResponse>(HttpMethod.Post, "/api/esim/apply", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Provision an eSIM profile (<c>POST /api/esim/apply</c>, operation <c>applyEsimProfile</c>).</summary>
        /// <param name="body">The request body as a plain JSON object with the fields of <see cref="ApplyEsimProfileRequest"/>.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<ApplyEsimProfileResponse> ProvisionAsync(IDictionary<string, object?> body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<ApplyEsimProfileResponse>(HttpMethod.Post, "/api/esim/apply", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Get eSIM by ICCID or eSIM ID (<c>GET /api/esim</c>, operation <c>getEsim</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimResponse> GetAsync(EsimsGetQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimResponse>(HttpMethod.Get, "/api/esim", query, null, options, cancellationToken);

        /// <summary>Get eSIMs list (<c>GET /api/esims</c>, operation <c>listEsims</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimsResponse> ListAsync(EsimsListQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimsResponse>(HttpMethod.Get, "/api/esims", query, null, options, cancellationToken);

        /// <summary>Get eSIM usage (<c>GET /api/esim/usage</c>, operation <c>getEsimUsage</c>).</summary>
        /// <param name="query">Query parameters (required).</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimUsageResponse> GetUsageAsync(EsimsGetUsageQuery query, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimUsageResponse>(HttpMethod.Get, "/api/esim/usage", RoamifyHttp.Require(query, nameof(query)), null, options, cancellationToken);

        /// <summary>Get eSIM usage details (<c>GET /api/esim/usage/details</c>, operation <c>getEsimUsageDetails</c>).</summary>
        /// <param name="query">Query parameters (required).</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimUsageDetailsResponse> GetUsageRecordsAsync(EsimsGetUsageRecordsQuery query, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimUsageDetailsResponse>(HttpMethod.Get, "/api/esim/usage/details", RoamifyHttp.Require(query, nameof(query)), null, options, cancellationToken);

        /// <summary>Get eSIM compatible top-ups (<c>GET /api/esim/topup/packages</c>, operation <c>getCompatibleTopUpPackages</c>).</summary>
        /// <param name="query">Query parameters (required).</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<TopUpPackagesResponse> ListTopUpsAsync(EsimsListTopUpsQuery query, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<TopUpPackagesResponse>(HttpMethod.Get, "/api/esim/topup/packages", RoamifyHttp.Require(query, nameof(query)), null, options, cancellationToken);

        /// <summary>Get eSIM packages history (<c>GET /api/esim/history</c>, operation <c>getEsimPackagesHistory</c>).</summary>
        /// <param name="query">Query parameters (required).</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimPackagesHistoryResponse> ListPackageHistoryAsync(EsimsListPackageHistoryQuery query, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimPackagesHistoryResponse>(HttpMethod.Get, "/api/esim/history", RoamifyHttp.Require(query, nameof(query)), null, options, cancellationToken);

        /// <summary>Send SMS (<c>POST /api/esim/sms</c>, operation <c>sendEsimSms</c>).</summary>
        /// <param name="body">The request body as the generated model.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<SendEsimSmsResponse> SendSmsAsync(SendEsimSmsRequest body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<SendEsimSmsResponse>(HttpMethod.Post, "/api/esim/sms", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Send SMS (<c>POST /api/esim/sms</c>, operation <c>sendEsimSms</c>).</summary>
        /// <param name="body">The request body as a plain JSON object with the fields of <see cref="SendEsimSmsRequest"/>.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<SendEsimSmsResponse> SendSmsAsync(IDictionary<string, object?> body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<SendEsimSmsResponse>(HttpMethod.Post, "/api/esim/sms", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Create a hosted installation guide link (<c>POST /api/esim/link</c>, operation <c>createEsimLink</c>).</summary>
        /// <param name="body">The request body as the generated model.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimLinkResponse> CreateInstallGuideAsync(CreateEsimLinkRequest body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimLinkResponse>(HttpMethod.Post, "/api/esim/link", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Create a hosted installation guide link (<c>POST /api/esim/link</c>, operation <c>createEsimLink</c>).</summary>
        /// <param name="body">The request body as a plain JSON object with the fields of <see cref="CreateEsimLinkRequest"/>.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimLinkResponse> CreateInstallGuideAsync(IDictionary<string, object?> body, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimLinkResponse>(HttpMethod.Post, "/api/esim/link", null, RoamifyHttp.Require(body, nameof(body)), options, cancellationToken);

        /// <summary>Get eSIM events (<c>GET /api/esim/events</c>, operation <c>getEsimEvents</c>).</summary>
        /// <param name="query">Query parameters.</param>
        /// <param name="cancellationToken">Cancels the call.</param>
        /// <param name="options">Per-call options such as the timeout.</param>
        /// <exception cref="RoamifyException">The API answered with a non-2xx status, or the request failed.</exception>
        public Task<EsimEvents> ListEventsAsync(EsimsListEventsQuery? query = null, CancellationToken cancellationToken = default, RequestOptions? options = null)
            => _http.SendAsync<EsimEvents>(HttpMethod.Get, "/api/esim/events", query, null, options, cancellationToken);
    }
}
