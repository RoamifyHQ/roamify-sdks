// Hand-written facade (listed in .openapi-generator-ignore). Methods follow spec/names.json.
#nullable enable
using System;
using System.Collections.Generic;

namespace Roamify
{
    /// <summary>Query parameters of <see cref="EsimsResource.ListCountriesAsync"/> (<c>GET /api/esim/countries</c>).</summary>
    public sealed class EsimsListCountriesQuery : RoamifyQuery
    {
        /// <summary>Filter countries by geography scope. One of: local, regional, global.</summary>
        public string? Geography { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("geography", Geography);
        }
    }

    /// <summary>Query parameters of <see cref="EsimsResource.ListPackagesAsync"/> (<c>GET /api/esim/packages</c>).</summary>
    public sealed class EsimsListPackagesQuery : RoamifyQuery
    {
        /// <summary>Page number to retrieve, starting at 1.</summary>
        public int? Page { get; set; }

        /// <summary>Destinations per page, from 1 to 250. Default 50.</summary>
        public int? PageSize { get; set; }

        /// <summary>Full country name filter. Use the name value from GET /api/esim/countries.</summary>
        public string? Country { get; set; }

        /// <summary>ISO country code filter. Use the code value from GET /api/esim/countries.</summary>
        public string? CountryCode { get; set; }

        /// <summary>Only destinations whose network coverage (signals[].code) includes this country code, for example FR, so regional and global destinations that cover it are returned too. Accepted by the API; not in the guide.</summary>
        public string? Code { get; set; }

        /// <summary>The geography of the eSIM packages: local, regional or global packages. One of: local, regional, global.</summary>
        public string? Geography { get; set; }

        /// <summary>The number of days for which the eSIM package is valid.</summary>
        public int? Days { get; set; }

        /// <summary>The amount of data in GB for which the eSIM package is valid.</summary>
        public double? Gbs { get; set; }

        /// <summary>The flag to indicate if the eSIM package is unlimited.</summary>
        public bool? IsUnlimited { get; set; }

        /// <summary>The ID of the eSIM package.</summary>
        public string? PackageId { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("page", Page);
            builder.Add("pageSize", PageSize);
            builder.Add("country", Country);
            builder.Add("countryCode", CountryCode);
            builder.Add("code", Code);
            builder.Add("geography", Geography);
            builder.Add("days", Days);
            builder.Add("gbs", Gbs);
            builder.Add("isUnlimited", IsUnlimited);
            builder.Add("packageId", PackageId);
        }
    }

    /// <summary>Query parameters of <see cref="EsimsResource.GetAsync"/> (<c>GET /api/esim</c>).</summary>
    public sealed class EsimsGetQuery : RoamifyQuery
    {
        /// <summary>The ICCID of the eSIM. Provide either iccid or esimId, but not both. Send exactly one of iccid and esimId.</summary>
        public string? Iccid { get; set; }

        /// <summary>The ID of the eSIM. Provide either iccid or esimId, but not both. Send exactly one of iccid and esimId.</summary>
        public string? EsimId { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("iccid", Iccid);
            builder.Add("esimId", EsimId);
        }
    }

    /// <summary>Query parameters of <see cref="EsimsResource.ListAsync"/> (<c>GET /api/esims</c>).</summary>
    public sealed class EsimsListQuery : RoamifyQuery
    {
        /// <summary>Filter by status: NEW (not yet processed), READY (ready to be downloaded), INSTALLED, REVOKED, EXPIRED or UNKNOWN. One of: NEW, READY, INSTALLED, REVOKED, EXPIRED, UNKNOWN.</summary>
        public string? Status { get; set; }

        /// <summary>The number of eSIMs to return.</summary>
        public int? Limit { get; set; }

        /// <summary>Only the eSIMs of the order created with this referenceId. status and limit are then ignored, data becomes {"esims": [...]}, and an unknown referenceId answers 404.</summary>
        public string? ReferenceId { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("status", Status);
            builder.Add("limit", Limit);
            builder.Add("referenceId", ReferenceId);
        }
    }

    /// <summary>Query parameters of <see cref="EsimsResource.GetUsageAsync"/> (<c>GET /api/esim/usage</c>).</summary>
    public sealed class EsimsGetUsageQuery : RoamifyQuery
    {
        /// <summary>Required. The ICCID of the eSIM.</summary>
        public string? Iccid { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("iccid", Iccid);
        }
    }

    /// <summary>Query parameters of <see cref="EsimsResource.GetUsageDetailsAsync"/> (<c>GET /api/esim/usage/details</c>).</summary>
    public sealed class EsimsGetUsageDetailsQuery : RoamifyQuery
    {
        /// <summary>Required. The ICCID of the eSIM.</summary>
        public string? Iccid { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("iccid", Iccid);
        }
    }

    /// <summary>Query parameters of <see cref="EsimsResource.ListTopUpPackagesAsync"/> (<c>GET /api/esim/topup/packages</c>).</summary>
    public sealed class EsimsListTopUpPackagesQuery : RoamifyQuery
    {
        /// <summary>Required. The ICCID of the eSIM.</summary>
        public string? Iccid { get; set; }

        /// <summary>The number of days for which the eSIM package is valid.</summary>
        public int? Days { get; set; }

        /// <summary>The amount of data in GB for which the eSIM package is valid.</summary>
        public double? Gbs { get; set; }

        /// <summary>The flag to indicate if the eSIM package is unlimited.</summary>
        public bool? IsUnlimited { get; set; }

        /// <summary>The ID of the eSIM package.</summary>
        public string? PackageId { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("iccid", Iccid);
            builder.Add("days", Days);
            builder.Add("gbs", Gbs);
            builder.Add("isUnlimited", IsUnlimited);
            builder.Add("packageId", PackageId);
        }
    }

    /// <summary>Query parameters of <see cref="EsimsResource.ListHistoryAsync"/> (<c>GET /api/esim/history</c>).</summary>
    public sealed class EsimsListHistoryQuery : RoamifyQuery
    {
        /// <summary>Required. The ICCID of the eSIM.</summary>
        public string? Iccid { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("iccid", Iccid);
        }
    }

    /// <summary>Query parameters of <see cref="EsimsResource.ListEventsAsync"/> (<c>GET /api/esim/events</c>).</summary>
    public sealed class EsimsListEventsQuery : RoamifyQuery
    {
        /// <summary>The ICCID of the eSIM. At least one of iccid, esimId, or referenceId is required. Send exactly one of iccid, esimId and referenceId.</summary>
        public string? Iccid { get; set; }

        /// <summary>The esimId provided by Roamify. Send exactly one of iccid, esimId and referenceId.</summary>
        public string? EsimId { get; set; }

        /// <summary>The referenceId provided by you when creating the order. Send exactly one of iccid, esimId and referenceId.</summary>
        public string? ReferenceId { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("iccid", Iccid);
            builder.Add("esimId", EsimId);
            builder.Add("referenceId", ReferenceId);
        }
    }

    /// <summary>Query parameters of <see cref="OrdersResource.GetAsync"/> (<c>GET /api/esim/order</c>).</summary>
    public sealed class OrdersGetQuery : RoamifyQuery
    {
        /// <summary>The ID of the eSIM order you want to retrieve. Provide either orderId or referenceId. Send exactly one of orderId and referenceId.</summary>
        public string? OrderId { get; set; }

        /// <summary>The reference ID of the eSIM order you want to retrieve. Provide either orderId or referenceId. Send exactly one of orderId and referenceId.</summary>
        public string? ReferenceId { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("orderId", OrderId);
            builder.Add("referenceId", ReferenceId);
        }
    }

    /// <summary>Query parameters of <see cref="OrdersResource.ListAsync"/> (<c>GET /api/esim/orders</c>).</summary>
    public sealed class OrdersListQuery : RoamifyQuery
    {
        /// <summary>The status of the eSIM orders: PENDING, COMPLETED, ARCHIVED, CANCELLED, REFUNDED, or REQUIRE_ACTION (orders that require action). One of: PENDING, COMPLETED, ARCHIVED, CANCELLED, REFUNDED, REQUIRE_ACTION.</summary>
        public string? Status { get; set; }

        /// <summary>The number of eSIM orders to return.</summary>
        public int? Limit { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("status", Status);
            builder.Add("limit", Limit);
        }
    }

    /// <summary>Query parameters of <see cref="VouchersResource.ListAsync"/> (<c>GET /api/esim/vouchers</c>).</summary>
    public sealed class VouchersListQuery : RoamifyQuery
    {
        /// <summary>Return only the vouchers minted under this reference ID.</summary>
        public string? ReferenceId { get; set; }

        /// <summary>Return only the vouchers in this status, in uppercase. One of: ACTIVE, REDEEMED, CANCELLED.</summary>
        public string? Status { get; set; }

        /// <summary>Return only the vouchers for this package.</summary>
        public string? PackageId { get; set; }

        /// <summary>The maximum number of vouchers to return. A whole number of at least 1.</summary>
        public int? Limit { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("referenceId", ReferenceId);
            builder.Add("status", Status);
            builder.Add("packageId", PackageId);
            builder.Add("limit", Limit);
        }
    }

    /// <summary>Query parameters of <see cref="RefundsResource.GetAsync"/> (<c>GET /api/refund</c>).</summary>
    public sealed class RefundsGetQuery : RoamifyQuery
    {
        /// <summary>The request. Send exactly one of refundId, esimId or iccid. Send exactly one of refundId, esimId and iccid.</summary>
        public string? RefundId { get; set; }

        /// <summary>Returns the newest request for that eSIM. Send exactly one of refundId, esimId and iccid.</summary>
        public string? EsimId { get; set; }

        /// <summary>Returns the newest request for that ICCID. Send exactly one of refundId, esimId and iccid.</summary>
        public string? Iccid { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("refundId", RefundId);
            builder.Add("esimId", EsimId);
            builder.Add("iccid", Iccid);
        }
    }

    /// <summary>Query parameters of <see cref="RefundsResource.ListAsync"/> (<c>GET /api/refunds</c>).</summary>
    public sealed class RefundsListQuery : RoamifyQuery
    {
        /// <summary>Only requests with this status. One of: PENDING, PROCESSING, REFUNDED, REJECTED, CANCELLED.</summary>
        public string? Status { get; set; }

        /// <summary>Only requests for that eSIM. Send at most one of iccid or esimId. Send at most one of esimId and iccid.</summary>
        public string? Iccid { get; set; }

        /// <summary>Only requests for that eSIM. Send at most one of iccid or esimId. Send at most one of esimId and iccid.</summary>
        public string? EsimId { get; set; }

        /// <summary>Page size, from 1 to 100.</summary>
        public int? Limit { get; set; }

        /// <summary>The nextCursor of the previous page.</summary>
        public string? Cursor { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("status", Status);
            builder.Add("iccid", Iccid);
            builder.Add("esimId", EsimId);
            builder.Add("limit", Limit);
            builder.Add("cursor", Cursor);
        }
    }

    /// <summary>Query parameters of <see cref="InsuranceResource.ListCountriesAsync"/> (<c>GET /api/insurance/countries</c>).</summary>
    public sealed class InsuranceListCountriesQuery : RoamifyQuery
    {
        /// <summary>Filter countries by geography scope. Matching is case-insensitive. One of: local, regional, global.</summary>
        public string? Geography { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("geography", Geography);
        }
    }

    /// <summary>Query parameters of <see cref="InsuranceResource.ListPackagesAsync"/> (<c>GET /api/insurance/packages</c>).</summary>
    public sealed class InsuranceListPackagesQuery : RoamifyQuery
    {
        /// <summary>The geography of the insurance packages. Matching is case-insensitive. One of: local, regional, global.</summary>
        public string? Geography { get; set; }

        /// <summary>Full country name filter. Use the name value from GET /api/insurance/countries.</summary>
        public string? Country { get; set; }

        /// <summary>ISO country code filter. Use the code value from GET /api/insurance/countries.</summary>
        public string? CountryCode { get; set; }

        /// <summary>The ID of a specific insurance package.</summary>
        public string? PackageId { get; set; }

        /// <summary>The coverage duration in days. Only packages whose day matches exactly are returned.</summary>
        public int? Day { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("geography", Geography);
            builder.Add("country", Country);
            builder.Add("countryCode", CountryCode);
            builder.Add("packageId", PackageId);
            builder.Add("day", Day);
        }
    }

    /// <summary>Query parameters of <see cref="InsuranceResource.GetPackageAsync"/> (<c>GET /api/insurance/package</c>).</summary>
    public sealed class InsuranceGetPackageQuery : RoamifyQuery
    {
        /// <summary>Required. The ID of the insurance package you want to retrieve.</summary>
        public string? PackageId { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("packageId", PackageId);
        }
    }

    /// <summary>Query parameters of <see cref="InsuranceResource.GetOrderAsync"/> (<c>GET /api/insurance/order</c>).</summary>
    public sealed class InsuranceGetOrderQuery : RoamifyQuery
    {
        /// <summary>The ID of the insurance order. Provide exactly one of orderId or referenceId. Send exactly one of orderId and referenceId.</summary>
        public string? OrderId { get; set; }

        /// <summary>The reference ID of the insurance order. Provide exactly one of orderId or referenceId. Send exactly one of orderId and referenceId.</summary>
        public string? ReferenceId { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("orderId", OrderId);
            builder.Add("referenceId", ReferenceId);
        }
    }

    /// <summary>Query parameters of <see cref="InsuranceResource.ListOrdersAsync"/> (<c>GET /api/insurance/orders</c>).</summary>
    public sealed class InsuranceListOrdersQuery : RoamifyQuery
    {
        /// <summary>The status of the insurance orders to return. Matching is exact and case-sensitive.</summary>
        public string? Status { get; set; }

        /// <summary>The number of insurance orders to return.</summary>
        public int? Limit { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("status", Status);
            builder.Add("limit", Limit);
        }
    }

    /// <summary>Query parameters of <see cref="InsuranceResource.GetPolicyAsync"/> (<c>GET /api/insurance/policy</c>).</summary>
    public sealed class InsuranceGetPolicyQuery : RoamifyQuery
    {
        /// <summary>Required. The ID of the insurance policy you want to retrieve.</summary>
        public string? PolicyId { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("policyId", PolicyId);
        }
    }

    /// <summary>Query parameters of <see cref="InsuranceResource.ListPoliciesAsync"/> (<c>GET /api/insurance/policies</c>).</summary>
    public sealed class InsuranceListPoliciesQuery : RoamifyQuery
    {
        /// <summary>Return only the policies reserved through this order.</summary>
        public string? OrderId { get; set; }

        /// <summary>Only policies with this status: NEW, PENDING, ISSUED, ACTIVE, EXPIRED, CANCELLED, REQUIRE_ACTION or UNKNOWN.</summary>
        public string? Status { get; set; }

        /// <summary>The number of policies to return.</summary>
        public int? Limit { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("orderId", OrderId);
            builder.Add("status", Status);
            builder.Add("limit", Limit);
        }
    }

    /// <summary>Query parameters of <see cref="ExchangeRatesResource.GetAsync"/> (<c>GET /api/rates</c>).</summary>
    public sealed class ExchangeRatesGetQuery : RoamifyQuery
    {
        /// <summary>The source currency code. Optional: leave it out to get every currency. A comma-separated list (USD,CAD) is accepted.</summary>
        public string? Source { get; set; }

        /// <summary>The target currency code. Optional: leave it out to get every currency. A comma-separated list (USD,CAD) is accepted.</summary>
        public string? Target { get; set; }

        /// <summary>The date and time for which you want the exchange rate, in ISO 8601 format. If not provided, the latest exchange rate is used. Do not combine with from, to or interval. ISO 8601 (for example 2023-01-01T00:00:00Z) or Unix seconds.</summary>
        public string? Datetime { get; set; }

        /// <summary>The start date for the historical data, in ISO 8601 format. ISO 8601 (for example 2023-01-01T00:00:00Z) or Unix seconds.</summary>
        public string? From { get; set; }

        /// <summary>The end date for the historical data, in ISO 8601 format. ISO 8601 (for example 2023-01-01T00:00:00Z) or Unix seconds.</summary>
        public string? To { get; set; }

        /// <summary>The interval for the historical data. Required when from or to is provided. One of: day, hour, minute.</summary>
        public string? Interval { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("source", Source);
            builder.Add("target", Target);
            builder.Add("datetime", Datetime);
            builder.Add("from", From);
            builder.Add("to", To);
            builder.Add("interval", Interval);
        }
    }

    /// <summary>Query parameters of <see cref="AffiliateResource.ListPackagesAsync"/> (<c>GET /api/esim/{partnerSlug}/packages</c>).</summary>
    public sealed class AffiliateListPackagesQuery : RoamifyQuery
    {
        /// <summary>Only destinations with this country code.</summary>
        public string? CountryCode { get; set; }

        /// <summary>Alias of countryCode (affiliates have always sent the code here). Used only when countryCode is absent.</summary>
        public string? Country { get; set; }

        /// <summary>Only destinations whose network coverage includes this country code.</summary>
        public string? Code { get; set; }

        /// <summary>local, regional or global. One of: local, regional, global.</summary>
        public string? Geography { get; set; }

        /// <summary>Only packages valid for exactly this many days.</summary>
        public int? Days { get; set; }

        /// <summary>Only packages with exactly this much data, in GB.</summary>
        public double? Gbs { get; set; }

        /// <summary>Send true to return only unlimited packages.</summary>
        public bool? IsUnlimited { get; set; }

        /// <summary>Only the package with this ID.</summary>
        public string? PackageId { get; set; }

        internal override void AddTo(QueryBuilder builder)
        {
            builder.Add("countryCode", CountryCode);
            builder.Add("country", Country);
            builder.Add("code", Code);
            builder.Add("geography", Geography);
            builder.Add("days", Days);
            builder.Add("gbs", Gbs);
            builder.Add("isUnlimited", IsUnlimited);
            builder.Add("packageId", PackageId);
        }
    }
}
