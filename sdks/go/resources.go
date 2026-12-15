// Hand-written facade (listed in .openapi-generator-ignore): one resource per key of spec/names.json, one method per
// operation. Each method calls the generated API service, so request building and decoding stay in generated code;
// options, retries and errors are handled by Client.call (roamify.go).

package roamify

import (
	"context"
	"net/http"
)

// HealthResource holds the health operations. Use it as client.Health.
type HealthResource struct{ c *Client }

// Check calls GET /api/health (getHealth): Check API health.
func (r *HealthResource) Check(ctx context.Context, opts ...RequestOption) (*HealthResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*HealthResponse, *http.Response, error) {
		req := r.c.api.HealthAPI.GetHealth(ctx)
		return req.Execute()
	})
}

// EsimsResource holds the esims operations. Use it as client.Esims.
type EsimsResource struct{ c *Client }

// EsimsListCountriesParams holds the query parameters of Esims.ListCountries. A nil field is not sent.
type EsimsListCountriesParams struct {
	// Filter countries by geography scope.
	Geography *string `query:"geography"`
}

// ListCountries calls GET /api/esim/countries (getEsimCountries): Get eSIM supported countries.
func (r *EsimsResource) ListCountries(ctx context.Context, params *EsimsListCountriesParams, opts ...RequestOption) (*EsimCountriesResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*EsimCountriesResponse, *http.Response, error) {
		req := r.c.api.ESIMCatalogAPI.GetEsimCountries(ctx)
		if params != nil {
			if params.Geography != nil {
				req = req.Geography(*params.Geography)
			}
		}
		return req.Execute()
	})
}

// EsimsListPackagesParams holds the query parameters of Esims.ListPackages. A nil field is not sent.
type EsimsListPackagesParams struct {
	// Page number to retrieve, starting at 1.
	Page *int32 `query:"page"`
	// Destinations per page, from 1 to 250. Default 50.
	PageSize *int32 `query:"pageSize"`
	// Full country name filter. Use the `name` value from `GET /api/esim/countries`.
	Country *string `query:"country"`
	// ISO country code filter. Use the `code` value from `GET /api/esim/countries`.
	CountryCode *string `query:"countryCode"`
	// Only destinations whose network coverage (`signals[].code`) includes this country code, for example `FR`, so
	// regional and global destinations that cover it are returned too. Accepted by the API; not in the guide.
	Code *string `query:"code"`
	// The geography of the eSIM packages: `local`, `regional` or `global` packages.
	Geography *string `query:"geography"`
	// The number of days for which the eSIM package is valid.
	Days *int32 `query:"days"`
	// The amount of data in GB for which the eSIM package is valid.
	Gbs *float64 `query:"gbs"`
	// The flag to indicate if the eSIM package is unlimited.
	IsUnlimited *bool `query:"isUnlimited"`
	// The ID of the eSIM package.
	PackageId *string `query:"packageId"`
}

// ListPackages calls GET /api/esim/packages (getEsimPackages): Get eSIM packages.
func (r *EsimsResource) ListPackages(ctx context.Context, params *EsimsListPackagesParams, opts ...RequestOption) (*EsimPackagesResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*EsimPackagesResponse, *http.Response, error) {
		req := r.c.api.ESIMCatalogAPI.GetEsimPackages(ctx)
		if params != nil {
			if params.Page != nil {
				req = req.Page(*params.Page)
			}
			if params.PageSize != nil {
				req = req.PageSize(*params.PageSize)
			}
			if params.Country != nil {
				req = req.Country(*params.Country)
			}
			if params.CountryCode != nil {
				req = req.CountryCode(*params.CountryCode)
			}
			if params.Code != nil {
				req = req.Code(*params.Code)
			}
			if params.Geography != nil {
				req = req.Geography(*params.Geography)
			}
			if params.Days != nil {
				req = req.Days(*params.Days)
			}
			if params.Gbs != nil {
				req = req.Gbs(*params.Gbs)
			}
			if params.IsUnlimited != nil {
				req = req.IsUnlimited(*params.IsUnlimited)
			}
			if params.PackageId != nil {
				req = req.PackageId(*params.PackageId)
			}
		}
		return req.Execute()
	})
}

// ListDevices calls GET /api/compatible-devices (getCompatibleDevices): Get eSIM compatible devices.
func (r *EsimsResource) ListDevices(ctx context.Context, opts ...RequestOption) (*CompatibleDevicesResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*CompatibleDevicesResponse, *http.Response, error) {
		req := r.c.api.ESIMCatalogAPI.GetCompatibleDevices(ctx)
		return req.Execute()
	})
}

// Provision calls POST /api/esim/apply (applyEsimProfile): Provision an eSIM profile.
func (r *EsimsResource) Provision(ctx context.Context, body ApplyEsimProfileRequest, opts ...RequestOption) (*ApplyEsimProfileResponse, error) {
	return call(ctx, r.c, http.MethodPost, opts, func(ctx context.Context) (*ApplyEsimProfileResponse, *http.Response, error) {
		req := r.c.api.ESIMsAPI.ApplyEsimProfile(ctx)
		req = req.ApplyEsimProfileRequest(body)
		return req.Execute()
	})
}

// EsimsGetParams holds the query parameters of Esims.Get. A nil field is not sent.
type EsimsGetParams struct {
	// The ICCID of the eSIM. Provide either `iccid` or `esimId`, but not both. Send exactly one of `iccid` and
	// `esimId`.
	Iccid *string `query:"iccid"`
	// The ID of the eSIM. Provide either `iccid` or `esimId`, but not both. Send exactly one of `iccid` and
	// `esimId`.
	EsimId *string `query:"esimId"`
}

// Get calls GET /api/esim (getEsim): Get eSIM by ICCID or eSIM ID.
func (r *EsimsResource) Get(ctx context.Context, params *EsimsGetParams, opts ...RequestOption) (*EsimResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*EsimResponse, *http.Response, error) {
		req := r.c.api.ESIMsAPI.GetEsim(ctx)
		if params != nil {
			if params.Iccid != nil {
				req = req.Iccid(*params.Iccid)
			}
			if params.EsimId != nil {
				req = req.EsimId(*params.EsimId)
			}
		}
		return req.Execute()
	})
}

// EsimsListParams holds the query parameters of Esims.List. A nil field is not sent.
type EsimsListParams struct {
	// Filter by status: `NEW` (not yet processed), `READY` (ready to be downloaded), `INSTALLED`, `REVOKED`,
	// `EXPIRED` or `UNKNOWN`.
	Status *string `query:"status"`
	// The number of eSIMs to return.
	Limit *int32 `query:"limit"`
	// Only the eSIMs of the order created with this `referenceId`. `status` and `limit` are then ignored, `data`
	// becomes `{"esims": [...]}`, and an unknown `referenceId` answers `404`.
	ReferenceId *string `query:"referenceId"`
}

// List calls GET /api/esims (listEsims): Get eSIMs list.
func (r *EsimsResource) List(ctx context.Context, params *EsimsListParams, opts ...RequestOption) (*EsimsResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*EsimsResponse, *http.Response, error) {
		req := r.c.api.ESIMsAPI.ListEsims(ctx)
		if params != nil {
			if params.Status != nil {
				req = req.Status(*params.Status)
			}
			if params.Limit != nil {
				req = req.Limit(*params.Limit)
			}
			if params.ReferenceId != nil {
				req = req.ReferenceId(*params.ReferenceId)
			}
		}
		return req.Execute()
	})
}

// EsimsGetUsageParams holds the query parameters of Esims.GetUsage. A nil field is not sent.
type EsimsGetUsageParams struct {
	// The ICCID of the eSIM. Required.
	Iccid string `query:"iccid"`
}

// GetUsage calls GET /api/esim/usage (getEsimUsage): Get eSIM usage.
func (r *EsimsResource) GetUsage(ctx context.Context, params *EsimsGetUsageParams, opts ...RequestOption) (*EsimUsageResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*EsimUsageResponse, *http.Response, error) {
		req := r.c.api.ESIMsAPI.GetEsimUsage(ctx)
		if params != nil {
			req = req.Iccid(params.Iccid)
		}
		return req.Execute()
	})
}

// EsimsGetUsageRecordsParams holds the query parameters of Esims.GetUsageRecords. A nil field is not sent.
type EsimsGetUsageRecordsParams struct {
	// The ICCID of the eSIM. Required.
	Iccid string `query:"iccid"`
}

// GetUsageRecords calls GET /api/esim/usage/details (getEsimUsageDetails): Get eSIM usage details.
func (r *EsimsResource) GetUsageRecords(ctx context.Context, params *EsimsGetUsageRecordsParams, opts ...RequestOption) (*EsimUsageDetailsResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*EsimUsageDetailsResponse, *http.Response, error) {
		req := r.c.api.ESIMsAPI.GetEsimUsageDetails(ctx)
		if params != nil {
			req = req.Iccid(params.Iccid)
		}
		return req.Execute()
	})
}

// EsimsListTopUpsParams holds the query parameters of Esims.ListTopUps. A nil field is not sent.
type EsimsListTopUpsParams struct {
	// The ICCID of the eSIM. Required.
	Iccid string `query:"iccid"`
	// The number of days for which the eSIM package is valid.
	Days *int32 `query:"days"`
	// The amount of data in GB for which the eSIM package is valid.
	Gbs *float64 `query:"gbs"`
	// The flag to indicate if the eSIM package is unlimited.
	IsUnlimited *bool `query:"isUnlimited"`
	// The ID of the eSIM package.
	PackageId *string `query:"packageId"`
}

// ListTopUps calls GET /api/esim/topup/packages (getCompatibleTopUpPackages): Get eSIM compatible top-ups.
func (r *EsimsResource) ListTopUps(ctx context.Context, params *EsimsListTopUpsParams, opts ...RequestOption) (*TopUpPackagesResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*TopUpPackagesResponse, *http.Response, error) {
		req := r.c.api.ESIMsAPI.GetCompatibleTopUpPackages(ctx)
		if params != nil {
			req = req.Iccid(params.Iccid)
			if params.Days != nil {
				req = req.Days(*params.Days)
			}
			if params.Gbs != nil {
				req = req.Gbs(*params.Gbs)
			}
			if params.IsUnlimited != nil {
				req = req.IsUnlimited(*params.IsUnlimited)
			}
			if params.PackageId != nil {
				req = req.PackageId(*params.PackageId)
			}
		}
		return req.Execute()
	})
}

// EsimsListPackageHistoryParams holds the query parameters of Esims.ListPackageHistory. A nil field is not sent.
type EsimsListPackageHistoryParams struct {
	// The ICCID of the eSIM. Required.
	Iccid string `query:"iccid"`
}

// ListPackageHistory calls GET /api/esim/history (getEsimPackagesHistory): Get eSIM packages history.
func (r *EsimsResource) ListPackageHistory(ctx context.Context, params *EsimsListPackageHistoryParams, opts ...RequestOption) (*EsimPackagesHistoryResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*EsimPackagesHistoryResponse, *http.Response, error) {
		req := r.c.api.ESIMsAPI.GetEsimPackagesHistory(ctx)
		if params != nil {
			req = req.Iccid(params.Iccid)
		}
		return req.Execute()
	})
}

// SendSms calls POST /api/esim/sms (sendEsimSms): Send SMS.
func (r *EsimsResource) SendSms(ctx context.Context, body SendEsimSmsRequest, opts ...RequestOption) (*SendEsimSmsResponse, error) {
	return call(ctx, r.c, http.MethodPost, opts, func(ctx context.Context) (*SendEsimSmsResponse, *http.Response, error) {
		req := r.c.api.ESIMsAPI.SendEsimSms(ctx)
		req = req.SendEsimSmsRequest(body)
		return req.Execute()
	})
}

// CreateInstallGuide calls POST /api/esim/link (createEsimLink): Create a hosted installation guide link.
func (r *EsimsResource) CreateInstallGuide(ctx context.Context, body CreateEsimLinkRequest, opts ...RequestOption) (*EsimLinkResponse, error) {
	return call(ctx, r.c, http.MethodPost, opts, func(ctx context.Context) (*EsimLinkResponse, *http.Response, error) {
		req := r.c.api.ESIMsAPI.CreateEsimLink(ctx)
		req = req.CreateEsimLinkRequest(body)
		return req.Execute()
	})
}

// EsimsListEventsParams holds the query parameters of Esims.ListEvents. A nil field is not sent.
type EsimsListEventsParams struct {
	// The ICCID of the eSIM. At least one of `iccid`, `esimId`, or `referenceId` is required. Send exactly one of
	// `iccid`, `esimId` and `referenceId`.
	Iccid *string `query:"iccid"`
	// The esimId provided by Roamify. Send exactly one of `iccid`, `esimId` and `referenceId`.
	EsimId *string `query:"esimId"`
	// The referenceId provided by you when creating the order. Send exactly one of `iccid`, `esimId` and
	// `referenceId`.
	ReferenceId *string `query:"referenceId"`
}

// ListEvents calls GET /api/esim/events (getEsimEvents): Get eSIM events.
func (r *EsimsResource) ListEvents(ctx context.Context, params *EsimsListEventsParams, opts ...RequestOption) (*EsimEvents, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*EsimEvents, *http.Response, error) {
		req := r.c.api.ESIMsAPI.GetEsimEvents(ctx)
		if params != nil {
			if params.Iccid != nil {
				req = req.Iccid(*params.Iccid)
			}
			if params.EsimId != nil {
				req = req.EsimId(*params.EsimId)
			}
			if params.ReferenceId != nil {
				req = req.ReferenceId(*params.ReferenceId)
			}
		}
		return req.Execute()
	})
}

// OrdersResource holds the orders operations. Use it as client.Orders.
type OrdersResource struct{ c *Client }

// Create calls POST /api/esim/order (createEsimOrder): Create eSIM order.
func (r *OrdersResource) Create(ctx context.Context, body CreateEsimOrderRequest, opts ...RequestOption) (*EsimOrderResponse, error) {
	return call(ctx, r.c, http.MethodPost, opts, func(ctx context.Context) (*EsimOrderResponse, *http.Response, error) {
		req := r.c.api.OrdersAPI.CreateEsimOrder(ctx)
		req = req.CreateEsimOrderRequest(body)
		return req.Execute()
	})
}

// CreateInstant calls POST /api/esim/order/instant (createInstantEsimOrder): Create instant eSIM order.
func (r *OrdersResource) CreateInstant(ctx context.Context, body CreateEsimOrderRequest, opts ...RequestOption) (*InstantEsimOrderResponse, error) {
	return call(ctx, r.c, http.MethodPost, opts, func(ctx context.Context) (*InstantEsimOrderResponse, *http.Response, error) {
		req := r.c.api.OrdersAPI.CreateInstantEsimOrder(ctx)
		req = req.CreateEsimOrderRequest(body)
		return req.Execute()
	})
}

// TopUp calls POST /api/esim/order/topup (createTopUpOrder): Create top-up order.
func (r *OrdersResource) TopUp(ctx context.Context, body CreateTopUpOrderRequest, opts ...RequestOption) (*EsimOrderResponse, error) {
	return call(ctx, r.c, http.MethodPost, opts, func(ctx context.Context) (*EsimOrderResponse, *http.Response, error) {
		req := r.c.api.OrdersAPI.CreateTopUpOrder(ctx)
		req = req.CreateTopUpOrderRequest(body)
		return req.Execute()
	})
}

// OrdersGetParams holds the query parameters of Orders.Get. A nil field is not sent.
type OrdersGetParams struct {
	// The ID of the eSIM order you want to retrieve. Provide either `orderId` or `referenceId`. Send exactly one of
	// `orderId` and `referenceId`.
	OrderId *string `query:"orderId"`
	// The reference ID of the eSIM order you want to retrieve. Provide either `orderId` or `referenceId`. Send
	// exactly one of `orderId` and `referenceId`.
	ReferenceId *string `query:"referenceId"`
}

// Get calls GET /api/esim/order (getEsimOrder): Get eSIM order.
func (r *OrdersResource) Get(ctx context.Context, params *OrdersGetParams, opts ...RequestOption) (*EsimOrderResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*EsimOrderResponse, *http.Response, error) {
		req := r.c.api.OrdersAPI.GetEsimOrder(ctx)
		if params != nil {
			if params.OrderId != nil {
				req = req.OrderId(*params.OrderId)
			}
			if params.ReferenceId != nil {
				req = req.ReferenceId(*params.ReferenceId)
			}
		}
		return req.Execute()
	})
}

// OrdersListParams holds the query parameters of Orders.List. A nil field is not sent.
type OrdersListParams struct {
	// The status of the eSIM orders: `PENDING`, `COMPLETED`, `ARCHIVED`, `CANCELLED`, `REFUNDED`, or
	// `REQUIRE_ACTION` (orders that require action).
	Status *string `query:"status"`
	// The number of eSIM orders to return.
	Limit *int32 `query:"limit"`
}

// List calls GET /api/esim/orders (listEsimOrders): Get eSIM orders.
func (r *OrdersResource) List(ctx context.Context, params *OrdersListParams, opts ...RequestOption) (*EsimOrdersResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*EsimOrdersResponse, *http.Response, error) {
		req := r.c.api.OrdersAPI.ListEsimOrders(ctx)
		if params != nil {
			if params.Status != nil {
				req = req.Status(*params.Status)
			}
			if params.Limit != nil {
				req = req.Limit(*params.Limit)
			}
		}
		return req.Execute()
	})
}

// BalanceResource holds the balance operations. Use it as client.Balance.
type BalanceResource struct{ c *Client }

// Get calls GET /api/balance (getBalance): Get account balance.
func (r *BalanceResource) Get(ctx context.Context, opts ...RequestOption) (*BalanceResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*BalanceResponse, *http.Response, error) {
		req := r.c.api.BalanceAPI.GetBalance(ctx)
		return req.Execute()
	})
}

// VouchersResource holds the vouchers operations. Use it as client.Vouchers.
type VouchersResource struct{ c *Client }

// Create calls POST /api/esim/vouchers (createVouchers): Create vouchers.
func (r *VouchersResource) Create(ctx context.Context, body CreateVouchersRequest, opts ...RequestOption) (*CreateVouchersResponse, error) {
	return call(ctx, r.c, http.MethodPost, opts, func(ctx context.Context) (*CreateVouchersResponse, *http.Response, error) {
		req := r.c.api.VouchersAPI.CreateVouchers(ctx)
		req = req.CreateVouchersRequest(body)
		return req.Execute()
	})
}

// VouchersListParams holds the query parameters of Vouchers.List. A nil field is not sent.
type VouchersListParams struct {
	// Return only the vouchers minted under this reference ID.
	ReferenceId *string `query:"referenceId"`
	// Return only the vouchers in this status, in uppercase.
	Status *string `query:"status"`
	// Return only the vouchers for this package.
	PackageId *string `query:"packageId"`
	// The maximum number of vouchers to return. A whole number of at least 1.
	Limit *int32 `query:"limit"`
}

// List calls GET /api/esim/vouchers (listVouchers): Get vouchers.
func (r *VouchersResource) List(ctx context.Context, params *VouchersListParams, opts ...RequestOption) (*VouchersResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*VouchersResponse, *http.Response, error) {
		req := r.c.api.VouchersAPI.ListVouchers(ctx)
		if params != nil {
			if params.ReferenceId != nil {
				req = req.ReferenceId(*params.ReferenceId)
			}
			if params.Status != nil {
				req = req.Status(*params.Status)
			}
			if params.PackageId != nil {
				req = req.PackageId(*params.PackageId)
			}
			if params.Limit != nil {
				req = req.Limit(*params.Limit)
			}
		}
		return req.Execute()
	})
}

// Get calls GET /api/esim/voucher/{voucherId} (getVoucher): Get voucher.
func (r *VouchersResource) Get(ctx context.Context, voucherId string, opts ...RequestOption) (*VoucherResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*VoucherResponse, *http.Response, error) {
		req := r.c.api.VouchersAPI.GetVoucher(ctx, voucherId)
		return req.Execute()
	})
}

// GetByCode calls GET /api/esim/voucher/code/{code} (getVoucherByCode): Get voucher by code.
func (r *VouchersResource) GetByCode(ctx context.Context, code string, opts ...RequestOption) (*VoucherResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*VoucherResponse, *http.Response, error) {
		req := r.c.api.VouchersAPI.GetVoucherByCode(ctx, code)
		return req.Execute()
	})
}

// Revoke calls PUT /api/esim/voucher/{voucherId}/revoke (revokeVoucher): Revoke voucher.
func (r *VouchersResource) Revoke(ctx context.Context, voucherId string, opts ...RequestOption) (*RevokeVoucherResponse, error) {
	return call(ctx, r.c, http.MethodPut, opts, func(ctx context.Context) (*RevokeVoucherResponse, *http.Response, error) {
		req := r.c.api.VouchersAPI.RevokeVoucher(ctx, voucherId)
		return req.Execute()
	})
}

// RefundsResource holds the refunds operations. Use it as client.Refunds.
type RefundsResource struct{ c *Client }

// Create calls POST /api/refund (createRefundRequest): Create a refund request.
func (r *RefundsResource) Create(ctx context.Context, body CreateRefundRequest, opts ...RequestOption) (*CreateRefundResponse, error) {
	return call(ctx, r.c, http.MethodPost, opts, func(ctx context.Context) (*CreateRefundResponse, *http.Response, error) {
		req := r.c.api.RefundsAPI.CreateRefundRequest(ctx)
		req = req.CreateRefundRequest(body)
		return req.Execute()
	})
}

// CreateMany calls POST /api/refund/bulk (createBulkRefundRequests): Create refund requests in bulk.
func (r *RefundsResource) CreateMany(ctx context.Context, body CreateBulkRefundRequest, opts ...RequestOption) (*BulkRefundResponse, error) {
	return call(ctx, r.c, http.MethodPost, opts, func(ctx context.Context) (*BulkRefundResponse, *http.Response, error) {
		req := r.c.api.RefundsAPI.CreateBulkRefundRequests(ctx)
		req = req.CreateBulkRefundRequest(body)
		return req.Execute()
	})
}

// RefundsGetParams holds the query parameters of Refunds.Get. A nil field is not sent.
type RefundsGetParams struct {
	// The request. Send exactly one of `refundId`, `esimId` or `iccid`. Send exactly one of `refundId`, `esimId`
	// and `iccid`.
	RefundId *string `query:"refundId"`
	// Returns the newest request for that eSIM. Send exactly one of `refundId`, `esimId` and `iccid`.
	EsimId *string `query:"esimId"`
	// Returns the newest request for that ICCID. Send exactly one of `refundId`, `esimId` and `iccid`.
	Iccid *string `query:"iccid"`
}

// Get calls GET /api/refund (getRefundRequest): Get a refund request.
func (r *RefundsResource) Get(ctx context.Context, params *RefundsGetParams, opts ...RequestOption) (*RefundRequestResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*RefundRequestResponse, *http.Response, error) {
		req := r.c.api.RefundsAPI.GetRefundRequest(ctx)
		if params != nil {
			if params.RefundId != nil {
				req = req.RefundId(*params.RefundId)
			}
			if params.EsimId != nil {
				req = req.EsimId(*params.EsimId)
			}
			if params.Iccid != nil {
				req = req.Iccid(*params.Iccid)
			}
		}
		return req.Execute()
	})
}

// RefundsListParams holds the query parameters of Refunds.List. A nil field is not sent.
type RefundsListParams struct {
	// Only requests with this status.
	Status *RefundStatus `query:"status"`
	// Only requests for that eSIM. Send at most one of `iccid` or `esimId`. Send at most one of `esimId` and
	// `iccid`.
	Iccid *string `query:"iccid"`
	// Only requests for that eSIM. Send at most one of `iccid` or `esimId`. Send at most one of `esimId` and
	// `iccid`.
	EsimId *string `query:"esimId"`
	// Page size, from 1 to 100.
	Limit *int32 `query:"limit"`
	// The `nextCursor` of the previous page.
	Cursor *string `query:"cursor"`
}

// List calls GET /api/refunds (listRefundRequests): List refund requests.
func (r *RefundsResource) List(ctx context.Context, params *RefundsListParams, opts ...RequestOption) (*RefundRequestsResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*RefundRequestsResponse, *http.Response, error) {
		req := r.c.api.RefundsAPI.ListRefundRequests(ctx)
		if params != nil {
			if params.Status != nil {
				req = req.Status(*params.Status)
			}
			if params.Iccid != nil {
				req = req.Iccid(*params.Iccid)
			}
			if params.EsimId != nil {
				req = req.EsimId(*params.EsimId)
			}
			if params.Limit != nil {
				req = req.Limit(*params.Limit)
			}
			if params.Cursor != nil {
				req = req.Cursor(*params.Cursor)
			}
		}
		return req.Execute()
	})
}

// Cancel calls PUT /api/refund/{refundId}/cancel (cancelRefundRequest): Cancel a refund request.
func (r *RefundsResource) Cancel(ctx context.Context, refundId string, opts ...RequestOption) (*RefundRequestResponse, error) {
	return call(ctx, r.c, http.MethodPut, opts, func(ctx context.Context) (*RefundRequestResponse, *http.Response, error) {
		req := r.c.api.RefundsAPI.CancelRefundRequest(ctx, refundId)
		return req.Execute()
	})
}

// InsuranceResource holds the insurance operations. Use it as client.Insurance.
type InsuranceResource struct{ c *Client }

// InsuranceListCountriesParams holds the query parameters of Insurance.ListCountries. A nil field is not sent.
type InsuranceListCountriesParams struct {
	// Filter countries by geography scope. Matching is case-insensitive.
	Geography *string `query:"geography"`
}

// ListCountries calls GET /api/insurance/countries (getInsuranceCountries): Get insurance countries.
func (r *InsuranceResource) ListCountries(ctx context.Context, params *InsuranceListCountriesParams, opts ...RequestOption) (*InsuranceCountriesResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*InsuranceCountriesResponse, *http.Response, error) {
		req := r.c.api.InsuranceAPI.GetInsuranceCountries(ctx)
		if params != nil {
			if params.Geography != nil {
				req = req.Geography(*params.Geography)
			}
		}
		return req.Execute()
	})
}

// InsuranceListPackagesParams holds the query parameters of Insurance.ListPackages. A nil field is not sent.
type InsuranceListPackagesParams struct {
	// The geography of the insurance packages. Matching is case-insensitive.
	Geography *string `query:"geography"`
	// Full country name filter. Use the `name` value from `GET /api/insurance/countries`.
	Country *string `query:"country"`
	// ISO country code filter. Use the `code` value from `GET /api/insurance/countries`.
	CountryCode *string `query:"countryCode"`
	// The ID of a specific insurance package.
	PackageId *string `query:"packageId"`
	// The coverage duration in days. Only packages whose `day` matches exactly are returned.
	Day *int32 `query:"day"`
}

// ListPackages calls GET /api/insurance/packages (getInsurancePackages): Get insurance packages.
func (r *InsuranceResource) ListPackages(ctx context.Context, params *InsuranceListPackagesParams, opts ...RequestOption) (*InsurancePackagesResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*InsurancePackagesResponse, *http.Response, error) {
		req := r.c.api.InsuranceAPI.GetInsurancePackages(ctx)
		if params != nil {
			if params.Geography != nil {
				req = req.Geography(*params.Geography)
			}
			if params.Country != nil {
				req = req.Country(*params.Country)
			}
			if params.CountryCode != nil {
				req = req.CountryCode(*params.CountryCode)
			}
			if params.PackageId != nil {
				req = req.PackageId(*params.PackageId)
			}
			if params.Day != nil {
				req = req.Day(*params.Day)
			}
		}
		return req.Execute()
	})
}

// InsuranceGetPackageParams holds the query parameters of Insurance.GetPackage. A nil field is not sent.
type InsuranceGetPackageParams struct {
	// The ID of the insurance package you want to retrieve. Required.
	PackageId string `query:"packageId"`
}

// GetPackage calls GET /api/insurance/package (getInsurancePackage): Get a single insurance package.
func (r *InsuranceResource) GetPackage(ctx context.Context, params *InsuranceGetPackageParams, opts ...RequestOption) (*InsurancePackageResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*InsurancePackageResponse, *http.Response, error) {
		req := r.c.api.InsuranceAPI.GetInsurancePackage(ctx)
		if params != nil {
			req = req.PackageId(params.PackageId)
		}
		return req.Execute()
	})
}

// CreateOrder calls POST /api/insurance/order (createInsuranceOrder): Create insurance order.
func (r *InsuranceResource) CreateOrder(ctx context.Context, body CreateInsuranceOrderRequest, opts ...RequestOption) (*InsuranceOrderResponse, error) {
	return call(ctx, r.c, http.MethodPost, opts, func(ctx context.Context) (*InsuranceOrderResponse, *http.Response, error) {
		req := r.c.api.InsuranceAPI.CreateInsuranceOrder(ctx)
		req = req.CreateInsuranceOrderRequest(body)
		return req.Execute()
	})
}

// InsuranceGetOrderParams holds the query parameters of Insurance.GetOrder. A nil field is not sent.
type InsuranceGetOrderParams struct {
	// The ID of the insurance order. Provide exactly one of `orderId` or `referenceId`. Send exactly one of
	// `orderId` and `referenceId`.
	OrderId *string `query:"orderId"`
	// The reference ID of the insurance order. Provide exactly one of `orderId` or `referenceId`. Send exactly one
	// of `orderId` and `referenceId`.
	ReferenceId *string `query:"referenceId"`
}

// GetOrder calls GET /api/insurance/order (getInsuranceOrder): Get insurance order.
func (r *InsuranceResource) GetOrder(ctx context.Context, params *InsuranceGetOrderParams, opts ...RequestOption) (*InsuranceOrderResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*InsuranceOrderResponse, *http.Response, error) {
		req := r.c.api.InsuranceAPI.GetInsuranceOrder(ctx)
		if params != nil {
			if params.OrderId != nil {
				req = req.OrderId(*params.OrderId)
			}
			if params.ReferenceId != nil {
				req = req.ReferenceId(*params.ReferenceId)
			}
		}
		return req.Execute()
	})
}

// InsuranceListOrdersParams holds the query parameters of Insurance.ListOrders. A nil field is not sent.
type InsuranceListOrdersParams struct {
	// The status of the insurance orders to return. Matching is exact and case-sensitive.
	Status *string `query:"status"`
	// The number of insurance orders to return.
	Limit *int32 `query:"limit"`
}

// ListOrders calls GET /api/insurance/orders (listInsuranceOrders): Get insurance orders.
func (r *InsuranceResource) ListOrders(ctx context.Context, params *InsuranceListOrdersParams, opts ...RequestOption) (*InsuranceOrdersResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*InsuranceOrdersResponse, *http.Response, error) {
		req := r.c.api.InsuranceAPI.ListInsuranceOrders(ctx)
		if params != nil {
			if params.Status != nil {
				req = req.Status(*params.Status)
			}
			if params.Limit != nil {
				req = req.Limit(*params.Limit)
			}
		}
		return req.Execute()
	})
}

// IssuePolicy calls POST /api/insurance/apply (applyInsurance): Issue a reserved insurance policy to a named traveller.
func (r *InsuranceResource) IssuePolicy(ctx context.Context, body ApplyInsuranceRequest, opts ...RequestOption) (*InsurancePolicyResponse, error) {
	return call(ctx, r.c, http.MethodPost, opts, func(ctx context.Context) (*InsurancePolicyResponse, *http.Response, error) {
		req := r.c.api.InsuranceAPI.ApplyInsurance(ctx)
		req = req.ApplyInsuranceRequest(body)
		return req.Execute()
	})
}

// InsuranceGetPolicyParams holds the query parameters of Insurance.GetPolicy. A nil field is not sent.
type InsuranceGetPolicyParams struct {
	// The ID of the insurance policy you want to retrieve. Required.
	PolicyId string `query:"policyId"`
}

// GetPolicy calls GET /api/insurance/policy (getInsurancePolicy): Get insurance policy.
func (r *InsuranceResource) GetPolicy(ctx context.Context, params *InsuranceGetPolicyParams, opts ...RequestOption) (*InsurancePolicyResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*InsurancePolicyResponse, *http.Response, error) {
		req := r.c.api.InsuranceAPI.GetInsurancePolicy(ctx)
		if params != nil {
			req = req.PolicyId(params.PolicyId)
		}
		return req.Execute()
	})
}

// InsuranceListPoliciesParams holds the query parameters of Insurance.ListPolicies. A nil field is not sent.
type InsuranceListPoliciesParams struct {
	// Return only the policies reserved through this order.
	OrderId *string `query:"orderId"`
	// Only policies with this status: `NEW`, `PENDING`, `ISSUED`, `ACTIVE`, `EXPIRED`, `CANCELLED`,
	// `REQUIRE_ACTION` or `UNKNOWN`.
	Status *string `query:"status"`
	// The number of policies to return.
	Limit *int32 `query:"limit"`
}

// ListPolicies calls GET /api/insurance/policies (listInsurancePolicies): Get insurance policies.
func (r *InsuranceResource) ListPolicies(ctx context.Context, params *InsuranceListPoliciesParams, opts ...RequestOption) (*InsurancePoliciesResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*InsurancePoliciesResponse, *http.Response, error) {
		req := r.c.api.InsuranceAPI.ListInsurancePolicies(ctx)
		if params != nil {
			if params.OrderId != nil {
				req = req.OrderId(*params.OrderId)
			}
			if params.Status != nil {
				req = req.Status(*params.Status)
			}
			if params.Limit != nil {
				req = req.Limit(*params.Limit)
			}
		}
		return req.Execute()
	})
}

// RatesResource holds the rates operations. Use it as client.Rates.
type RatesResource struct{ c *Client }

// ListCurrencies calls GET /api/currencies (getCurrencies): Get supported currencies.
func (r *RatesResource) ListCurrencies(ctx context.Context, opts ...RequestOption) (*CurrenciesResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*CurrenciesResponse, *http.Response, error) {
		req := r.c.api.ExchangeRatesAPI.GetCurrencies(ctx)
		return req.Execute()
	})
}

// RatesGetParams holds the query parameters of Rates.Get. A nil field is not sent.
type RatesGetParams struct {
	// The source currency code. Optional: leave it out to get every currency. A comma-separated list (`USD,CAD`) is
	// accepted.
	Source *string `query:"source"`
	// The target currency code. Optional: leave it out to get every currency. A comma-separated list (`USD,CAD`) is
	// accepted.
	Target *string `query:"target"`
	// The date and time for which you want the exchange rate, in ISO 8601 format. If not provided, the latest
	// exchange rate is used. Do not combine with `from`, `to` or `interval`. ISO 8601 (for example
	// `2023-01-01T00:00:00Z`) or Unix seconds.
	Datetime *string `query:"datetime"`
	// The start date for the historical data, in ISO 8601 format. ISO 8601 (for example `2023-01-01T00:00:00Z`) or
	// Unix seconds.
	From *string `query:"from"`
	// The end date for the historical data, in ISO 8601 format. ISO 8601 (for example `2023-01-01T00:00:00Z`) or
	// Unix seconds.
	To *string `query:"to"`
	// The interval for the historical data. Required when `from` or `to` is provided.
	Interval *string `query:"interval"`
}

// Get calls GET /api/rates (getExchangeRates): Get exchange rates.
func (r *RatesResource) Get(ctx context.Context, params *RatesGetParams, opts ...RequestOption) (*ExchangeRatesResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*ExchangeRatesResponse, *http.Response, error) {
		req := r.c.api.ExchangeRatesAPI.GetExchangeRates(ctx)
		if params != nil {
			if params.Source != nil {
				req = req.Source(*params.Source)
			}
			if params.Target != nil {
				req = req.Target(*params.Target)
			}
			if params.Datetime != nil {
				req = req.Datetime(*params.Datetime)
			}
			if params.From != nil {
				req = req.From(*params.From)
			}
			if params.To != nil {
				req = req.To(*params.To)
			}
			if params.Interval != nil {
				req = req.Interval(*params.Interval)
			}
		}
		return req.Execute()
	})
}

// AffiliateResource holds the affiliate operations. Use it as client.Affiliate.
type AffiliateResource struct{ c *Client }

// AffiliateListLinksParams holds the query parameters of Affiliate.ListLinks. A nil field is not sent.
type AffiliateListLinksParams struct {
	// Only destinations with this country code.
	CountryCode *string `query:"countryCode"`
	// Alias of `countryCode` (affiliates have always sent the code here). Used only when `countryCode` is absent.
	Country *string `query:"country"`
	// Only destinations whose network coverage includes this country code.
	Code *string `query:"code"`
	// `local`, `regional` or `global`.
	Geography *string `query:"geography"`
	// Only packages valid for exactly this many days.
	Days *int32 `query:"days"`
	// Only packages with exactly this much data, in GB.
	Gbs *float64 `query:"gbs"`
	// Send `true` to return only unlimited packages.
	IsUnlimited *bool `query:"isUnlimited"`
	// Only the package with this ID.
	PackageId *string `query:"packageId"`
}

// ListLinks calls GET /api/esim/{partnerSlug}/packages (getAffiliatePackages): List packages with your affiliate
// referral links.
func (r *AffiliateResource) ListLinks(ctx context.Context, partnerSlug string, params *AffiliateListLinksParams, opts ...RequestOption) (*AffiliatePackagesResponse, error) {
	return call(ctx, r.c, http.MethodGet, opts, func(ctx context.Context) (*AffiliatePackagesResponse, *http.Response, error) {
		req := r.c.api.AffiliateAPI.GetAffiliatePackages(ctx, partnerSlug)
		if params != nil {
			if params.CountryCode != nil {
				req = req.CountryCode(*params.CountryCode)
			}
			if params.Country != nil {
				req = req.Country(*params.Country)
			}
			if params.Code != nil {
				req = req.Code(*params.Code)
			}
			if params.Geography != nil {
				req = req.Geography(*params.Geography)
			}
			if params.Days != nil {
				req = req.Days(*params.Days)
			}
			if params.Gbs != nil {
				req = req.Gbs(*params.Gbs)
			}
			if params.IsUnlimited != nil {
				req = req.IsUnlimited(*params.IsUnlimited)
			}
			if params.PackageId != nil {
				req = req.PackageId(*params.PackageId)
			}
		}
		return req.Execute()
	})
}
