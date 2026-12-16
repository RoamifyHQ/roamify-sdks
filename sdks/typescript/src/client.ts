// Hand-written client for the Roamify partner API. The generated code lives in ./generated/.
import { BaseAPI, Configuration, FetchError, ResponseError } from './generated/runtime.js';
import {
  AffiliateApi,
  BalanceApi,
  ESIMCatalogApi,
  ESIMsApi,
  ExchangeRatesApi,
  HealthApi,
  InsuranceApi,
  OrdersApi,
  RefundsApi,
  VouchersApi,
} from './generated/apis/index.js';
import type {
  GetAffiliatePackagesRequest,
  GetCompatibleTopUpPackagesRequest,
  GetEsimCountriesRequest,
  GetEsimEventsRequest,
  GetEsimOrderRequest,
  GetEsimPackagesHistoryRequest,
  GetEsimPackagesRequest,
  GetEsimRequest,
  GetEsimUsageDetailsRequest,
  GetEsimUsageRequest,
  GetExchangeRatesRequest,
  GetInsuranceCountriesRequest,
  GetInsuranceOrderRequest,
  GetInsurancePackageRequest,
  GetInsurancePackagesRequest,
  GetInsurancePolicyRequest,
  GetRefundRequestRequest,
  ListEsimOrdersRequest,
  ListEsimsRequest,
  ListInsuranceOrdersRequest,
  ListInsurancePoliciesRequest,
  ListRefundRequestsRequest,
  ListVouchersRequest,
} from './generated/apis/index.js';
import type {
  AffiliatePackagesResponse,
  ApplyEsimProfileRequest,
  ApplyEsimProfileResponse,
  ApplyInsuranceRequest,
  BalanceResponse,
  BulkRefundResponse,
  CompatibleDevicesResponse,
  CreateBulkRefundRequest,
  CreateEsimLinkRequest,
  CreateEsimOrderRequest,
  CreateInsuranceOrderRequest,
  CreateRefundRequest,
  CreateRefundResponse,
  CreateTopUpOrderRequest,
  CreateVouchersRequest,
  CreateVouchersResponse,
  CurrenciesResponse,
  EsimCountriesResponse,
  EsimEvents,
  EsimLinkResponse,
  EsimOrderResponse,
  EsimOrdersResponse,
  EsimPackagesHistoryResponse,
  EsimPackagesResponse,
  EsimResponse,
  EsimUsageDetailsResponse,
  EsimUsageResponse,
  EsimsResponse,
  ExchangeRatesResponse,
  HealthResponse,
  InstantEsimOrderResponse,
  InsuranceCountriesResponse,
  InsuranceOrderResponse,
  InsuranceOrdersResponse,
  InsurancePackageResponse,
  InsurancePackagesResponse,
  InsurancePoliciesResponse,
  InsurancePolicyResponse,
  RefundRequestResponse,
  RefundRequestsResponse,
  RevokeVoucherResponse,
  SendEsimSmsRequest,
  SendEsimSmsResponse,
  TopUpPackagesResponse,
  VoucherResponse,
  VouchersResponse,
} from './generated/models/index.js';
import { APIConnectionError, APITimeoutError, RoamifyError } from './errors.js';
import { send, TimeoutError } from './transport.js';
import { VERSION } from './version.js';

/** The two Roamify environments. An access token works only in the environment that issued it. */
export const ENVIRONMENTS = {
  production: 'https://api.getroamify.com',
  development: 'https://api-dev.getroamify.com',
} as const;

export type Environment = keyof typeof ENVIRONMENTS;

export interface ClientOptions {
  /** Partner Portal access token. Default: the `ROAMIFY_API_KEY` environment variable. */
  apiKey?: string;
  /** `production` (default) or `development`. */
  environment?: Environment;
  /** Overrides the environment's URL (for a proxy or a mock server). */
  baseUrl?: string;
  /** Retries on top of the first attempt. Default 0 (no retries). See the README for what is retried. */
  maxRetries?: number;
  /** Per-request timeout in milliseconds. Default 60000. */
  timeout?: number;
  /** A `fetch` implementation to use instead of the global one (tests, proxies, instrumentation). */
  fetch?: typeof fetch;
}

/** Options for one call; they come last in every method. */
export interface RequestOptions {
  /** Timeout of this call in milliseconds (each attempt). */
  timeout?: number;
  /** Aborts the call. */
  signal?: AbortSignal;
}

const DEFAULT_TIMEOUT_MS = 60_000;

/** Client for the Roamify partner API. */
export class Roamify {
  /** health: see the README for every method. */
  readonly health: HealthResource;
  /** esims: see the README for every method. */
  readonly esims: EsimsResource;
  /** orders: see the README for every method. */
  readonly orders: OrdersResource;
  /** balance: see the README for every method. */
  readonly balance: BalanceResource;
  /** vouchers: see the README for every method. */
  readonly vouchers: VouchersResource;
  /** refunds: see the README for every method. */
  readonly refunds: RefundsResource;
  /** insurance: see the README for every method. */
  readonly insurance: InsuranceResource;
  /** rates: see the README for every method. */
  readonly rates: RatesResource;
  /** affiliate: see the README for every method. */
  readonly affiliate: AffiliateResource;

  readonly baseUrl: string;
  readonly maxRetries: number;
  readonly timeout: number;
  readonly #apiKey: string;
  readonly #fetch: typeof fetch;

  constructor(options: ClientOptions = {}) {
    const env = typeof process !== 'undefined' ? process.env : {};
    const apiKey = options.apiKey ?? env.ROAMIFY_API_KEY;
    if (!apiKey) {
      throw new Error(
        'Roamify: no API key. Pass { apiKey } or set the ROAMIFY_API_KEY environment variable ' +
          '(the access token from the Partner Portal).',
      );
    }
    const environment = options.environment ?? 'production';
    if (!Object.prototype.hasOwnProperty.call(ENVIRONMENTS, environment)) {
      throw new Error(`Roamify: unknown environment "${String(environment)}". Use "production" or "development".`);
    }
    const fetchImpl = options.fetch ?? (typeof fetch !== 'undefined' ? fetch : undefined);
    if (!fetchImpl) {
      throw new Error('Roamify: no global fetch. Use Node.js 18 or later, or pass { fetch }.');
    }
    const maxRetries = options.maxRetries ?? 0;
    if (!Number.isInteger(maxRetries) || maxRetries < 0) {
      throw new Error('Roamify: maxRetries must be a whole number, 0 or more.');
    }
    this.#apiKey = apiKey;
    this.#fetch = fetchImpl;
    this.baseUrl = (options.baseUrl ?? ENVIRONMENTS[environment]).replace(/\/+$/, '');
    this.maxRetries = maxRetries;
    this.timeout = options.timeout ?? DEFAULT_TIMEOUT_MS;
    this.health = new HealthResource(this);
    this.esims = new EsimsResource(this);
    this.orders = new OrdersResource(this);
    this.balance = new BalanceResource(this);
    this.vouchers = new VouchersResource(this);
    this.refunds = new RefundsResource(this);
    this.insurance = new InsuranceResource(this);
    this.rates = new RatesResource(this);
    this.affiliate = new AffiliateResource(this);
  }

  /** @internal Runs one generated API call with this client's transport and maps failures to RoamifyError. */
  async _call<A extends BaseAPI, T>(
    Api: new (configuration: Configuration) => A,
    run: (api: A, init: RequestInit) => Promise<T>,
    options: RequestOptions = {},
  ): Promise<T> {
    const configuration = new Configuration({
      basePath: this.baseUrl,
      headers: {
        Authorization: `Bearer ${this.#apiKey}`,
        'User-Agent': `roamify-typescript/${VERSION}`,
        Accept: 'application/json',
      },
      fetchApi: (url, init) =>
        send(String(url), init ?? {}, {
          fetch: this.#fetch,
          maxRetries: this.maxRetries,
          timeout: options.timeout ?? this.timeout,
          signal: options.signal,
        }),
    });
    try {
      return await run(new Api(configuration), {});
    } catch (err) {
      if (err instanceof ResponseError) throw await RoamifyError.fromResponse(err.response);
      if (err instanceof FetchError) {
        const cause = err.cause;
        const reason = cause instanceof Error ? cause.message : String(cause);
        const ErrorClass = cause instanceof TimeoutError ? APITimeoutError : APIConnectionError;
        throw new ErrorClass(`Network error: ${reason}`, { status: null, cause });
      }
      throw err;
    }
  }
}

/** `client.health` */
export class HealthResource {
  constructor(private readonly client: Roamify) {}

  /** Check API health. `GET /api/health` (getHealth). */
  check(options?: RequestOptions): Promise<HealthResponse> {
    return this.client._call(HealthApi, (api, init) => api.getHealth(init), options);
  }
}

/** `client.esims` */
export class EsimsResource {
  constructor(private readonly client: Roamify) {}

  /** Get eSIM supported countries. `GET /api/esim/countries` (getEsimCountries). */
  listCountries(query: GetEsimCountriesRequest = {}, options?: RequestOptions): Promise<EsimCountriesResponse> {
    return this.client._call(ESIMCatalogApi, (api, init) => api.getEsimCountries(query, init), options);
  }

  /** Get eSIM packages. `GET /api/esim/packages` (getEsimPackages). */
  listPackages(query: GetEsimPackagesRequest = {}, options?: RequestOptions): Promise<EsimPackagesResponse> {
    return this.client._call(ESIMCatalogApi, (api, init) => api.getEsimPackages(query, init), options);
  }

  /** List devices that support eSIM. `GET /api/compatible-devices` (getCompatibleDevices). */
  listDevices(options?: RequestOptions): Promise<CompatibleDevicesResponse> {
    return this.client._call(ESIMCatalogApi, (api, init) => api.getCompatibleDevices(init), options);
  }

  /** Provision an eSIM profile. `POST /api/esim/apply` (applyEsimProfile). */
  provision(body: ApplyEsimProfileRequest, options?: RequestOptions): Promise<ApplyEsimProfileResponse> {
    return this.client._call(ESIMsApi, (api, init) => api.applyEsimProfile({ applyEsimProfileRequest: body }, init), options);
  }

  /** Get eSIM by ICCID or eSIM ID. `GET /api/esim` (getEsim). */
  get(query: GetEsimRequest = {}, options?: RequestOptions): Promise<EsimResponse> {
    return this.client._call(ESIMsApi, (api, init) => api.getEsim(query, init), options);
  }

  /** Get eSIMs list. `GET /api/esims` (listEsims). */
  list(query: ListEsimsRequest = {}, options?: RequestOptions): Promise<EsimsResponse> {
    return this.client._call(ESIMsApi, (api, init) => api.listEsims(query, init), options);
  }

  /** Get eSIM usage. `GET /api/esim/usage` (getEsimUsage). */
  getUsage(query: GetEsimUsageRequest, options?: RequestOptions): Promise<EsimUsageResponse> {
    return this.client._call(ESIMsApi, (api, init) => api.getEsimUsage(query, init), options);
  }

  /** Get an eSIM's detailed usage records. `GET /api/esim/usage/details` (getEsimUsageDetails). */
  getUsageRecords(query: GetEsimUsageDetailsRequest, options?: RequestOptions): Promise<EsimUsageDetailsResponse> {
    return this.client._call(ESIMsApi, (api, init) => api.getEsimUsageDetails(query, init), options);
  }

  /** List top-up packages for an eSIM. `GET /api/esim/topup/packages` (getCompatibleTopUpPackages). */
  listTopUps(query: GetCompatibleTopUpPackagesRequest, options?: RequestOptions): Promise<TopUpPackagesResponse> {
    return this.client._call(ESIMsApi, (api, init) => api.getCompatibleTopUpPackages(query, init), options);
  }

  /** List an eSIM's package history. `GET /api/esim/history` (getEsimPackagesHistory). */
  listPackageHistory(query: GetEsimPackagesHistoryRequest, options?: RequestOptions): Promise<EsimPackagesHistoryResponse> {
    return this.client._call(ESIMsApi, (api, init) => api.getEsimPackagesHistory(query, init), options);
  }

  /** Send SMS. `POST /api/esim/sms` (sendEsimSms). */
  sendSms(body: SendEsimSmsRequest, options?: RequestOptions): Promise<SendEsimSmsResponse> {
    return this.client._call(ESIMsApi, (api, init) => api.sendEsimSms({ sendEsimSmsRequest: body }, init), options);
  }

  /** Create a hosted installation guide link. `POST /api/esim/link` (createEsimLink). */
  createInstallGuide(body: CreateEsimLinkRequest, options?: RequestOptions): Promise<EsimLinkResponse> {
    return this.client._call(ESIMsApi, (api, init) => api.createEsimLink({ createEsimLinkRequest: body }, init), options);
  }

  /** Get eSIM events. `GET /api/esim/events` (getEsimEvents). */
  listEvents(query: GetEsimEventsRequest = {}, options?: RequestOptions): Promise<EsimEvents> {
    return this.client._call(ESIMsApi, (api, init) => api.getEsimEvents(query, init), options);
  }
}

/** `client.orders` */
export class OrdersResource {
  constructor(private readonly client: Roamify) {}

  /** Create eSIM order. `POST /api/esim/order` (createEsimOrder). */
  create(body: CreateEsimOrderRequest, options?: RequestOptions): Promise<EsimOrderResponse> {
    return this.client._call(OrdersApi, (api, init) => api.createEsimOrder({ createEsimOrderRequest: body }, init), options);
  }

  /** Create instant eSIM order. `POST /api/esim/order/instant` (createInstantEsimOrder). */
  createInstant(body: CreateEsimOrderRequest, options?: RequestOptions): Promise<InstantEsimOrderResponse> {
    return this.client._call(OrdersApi, (api, init) => api.createInstantEsimOrder({ createEsimOrderRequest: body }, init), options);
  }

  /** Top up an existing eSIM. `POST /api/esim/order/topup` (createTopUpOrder). */
  topUp(body: CreateTopUpOrderRequest, options?: RequestOptions): Promise<EsimOrderResponse> {
    return this.client._call(OrdersApi, (api, init) => api.createTopUpOrder({ createTopUpOrderRequest: body }, init), options);
  }

  /** Get eSIM order. `GET /api/esim/order` (getEsimOrder). */
  get(query: GetEsimOrderRequest = {}, options?: RequestOptions): Promise<EsimOrderResponse> {
    return this.client._call(OrdersApi, (api, init) => api.getEsimOrder(query, init), options);
  }

  /** Get eSIM orders. `GET /api/esim/orders` (listEsimOrders). */
  list(query: ListEsimOrdersRequest = {}, options?: RequestOptions): Promise<EsimOrdersResponse> {
    return this.client._call(OrdersApi, (api, init) => api.listEsimOrders(query, init), options);
  }
}

/** `client.balance` */
export class BalanceResource {
  constructor(private readonly client: Roamify) {}

  /** Get account balance. `GET /api/balance` (getBalance). */
  get(options?: RequestOptions): Promise<BalanceResponse> {
    return this.client._call(BalanceApi, (api, init) => api.getBalance(init), options);
  }
}

/** `client.vouchers` */
export class VouchersResource {
  constructor(private readonly client: Roamify) {}

  /** Create vouchers. `POST /api/esim/vouchers` (createVouchers). */
  create(body: CreateVouchersRequest, options?: RequestOptions): Promise<CreateVouchersResponse> {
    return this.client._call(VouchersApi, (api, init) => api.createVouchers({ createVouchersRequest: body }, init), options);
  }

  /** Get vouchers. `GET /api/esim/vouchers` (listVouchers). */
  list(query: ListVouchersRequest = {}, options?: RequestOptions): Promise<VouchersResponse> {
    return this.client._call(VouchersApi, (api, init) => api.listVouchers(query, init), options);
  }

  /** Get voucher. `GET /api/esim/voucher/{voucherId}` (getVoucher). */
  get(voucherId: string, options?: RequestOptions): Promise<VoucherResponse> {
    return this.client._call(VouchersApi, (api, init) => api.getVoucher({ voucherId }, init), options);
  }

  /** Get voucher by code. `GET /api/esim/voucher/code/{code}` (getVoucherByCode). */
  getByCode(code: string, options?: RequestOptions): Promise<VoucherResponse> {
    return this.client._call(VouchersApi, (api, init) => api.getVoucherByCode({ code }, init), options);
  }

  /** Revoke voucher. `PUT /api/esim/voucher/{voucherId}/revoke` (revokeVoucher). */
  revoke(voucherId: string, options?: RequestOptions): Promise<RevokeVoucherResponse> {
    return this.client._call(VouchersApi, (api, init) => api.revokeVoucher({ voucherId }, init), options);
  }
}

/** `client.refunds` */
export class RefundsResource {
  constructor(private readonly client: Roamify) {}

  /** Create a refund request. `POST /api/refund` (createRefundRequest). */
  create(body: CreateRefundRequest, options?: RequestOptions): Promise<CreateRefundResponse> {
    return this.client._call(RefundsApi, (api, init) => api.createRefundRequest({ createRefundRequest: body }, init), options);
  }

  /** Create many refund requests in one call. `POST /api/refund/bulk` (createBulkRefundRequests). */
  createMany(body: CreateBulkRefundRequest, options?: RequestOptions): Promise<BulkRefundResponse> {
    return this.client._call(RefundsApi, (api, init) => api.createBulkRefundRequests({ createBulkRefundRequest: body }, init), options);
  }

  /** Get a refund request. `GET /api/refund` (getRefundRequest). */
  get(query: GetRefundRequestRequest = {}, options?: RequestOptions): Promise<RefundRequestResponse> {
    return this.client._call(RefundsApi, (api, init) => api.getRefundRequest(query, init), options);
  }

  /** List refund requests. `GET /api/refunds` (listRefundRequests). */
  list(query: ListRefundRequestsRequest = {}, options?: RequestOptions): Promise<RefundRequestsResponse> {
    return this.client._call(RefundsApi, (api, init) => api.listRefundRequests(query, init), options);
  }

  /** Cancel a refund request. `PUT /api/refund/{refundId}/cancel` (cancelRefundRequest). */
  cancel(refundId: string, options?: RequestOptions): Promise<RefundRequestResponse> {
    return this.client._call(RefundsApi, (api, init) => api.cancelRefundRequest({ refundId }, init), options);
  }
}

/** `client.insurance` */
export class InsuranceResource {
  constructor(private readonly client: Roamify) {}

  /** Get insurance countries. `GET /api/insurance/countries` (getInsuranceCountries). */
  listCountries(query: GetInsuranceCountriesRequest = {}, options?: RequestOptions): Promise<InsuranceCountriesResponse> {
    return this.client._call(InsuranceApi, (api, init) => api.getInsuranceCountries(query, init), options);
  }

  /** Get insurance packages. `GET /api/insurance/packages` (getInsurancePackages). */
  listPackages(query: GetInsurancePackagesRequest = {}, options?: RequestOptions): Promise<InsurancePackagesResponse> {
    return this.client._call(InsuranceApi, (api, init) => api.getInsurancePackages(query, init), options);
  }

  /** Get a single insurance package. `GET /api/insurance/package` (getInsurancePackage). */
  getPackage(query: GetInsurancePackageRequest, options?: RequestOptions): Promise<InsurancePackageResponse> {
    return this.client._call(InsuranceApi, (api, init) => api.getInsurancePackage(query, init), options);
  }

  /** Create insurance order. `POST /api/insurance/order` (createInsuranceOrder). */
  createOrder(body: CreateInsuranceOrderRequest, options?: RequestOptions): Promise<InsuranceOrderResponse> {
    return this.client._call(InsuranceApi, (api, init) => api.createInsuranceOrder({ createInsuranceOrderRequest: body }, init), options);
  }

  /** Get insurance order. `GET /api/insurance/order` (getInsuranceOrder). */
  getOrder(query: GetInsuranceOrderRequest = {}, options?: RequestOptions): Promise<InsuranceOrderResponse> {
    return this.client._call(InsuranceApi, (api, init) => api.getInsuranceOrder(query, init), options);
  }

  /** Get insurance orders. `GET /api/insurance/orders` (listInsuranceOrders). */
  listOrders(query: ListInsuranceOrdersRequest = {}, options?: RequestOptions): Promise<InsuranceOrdersResponse> {
    return this.client._call(InsuranceApi, (api, init) => api.listInsuranceOrders(query, init), options);
  }

  /** Issue a reserved insurance policy to a named traveller. `POST /api/insurance/apply` (applyInsurance). */
  issuePolicy(body: ApplyInsuranceRequest, options?: RequestOptions): Promise<InsurancePolicyResponse> {
    return this.client._call(InsuranceApi, (api, init) => api.applyInsurance({ applyInsuranceRequest: body }, init), options);
  }

  /** Get insurance policy. `GET /api/insurance/policy` (getInsurancePolicy). */
  getPolicy(query: GetInsurancePolicyRequest, options?: RequestOptions): Promise<InsurancePolicyResponse> {
    return this.client._call(InsuranceApi, (api, init) => api.getInsurancePolicy(query, init), options);
  }

  /** Get insurance policies. `GET /api/insurance/policies` (listInsurancePolicies). */
  listPolicies(query: ListInsurancePoliciesRequest = {}, options?: RequestOptions): Promise<InsurancePoliciesResponse> {
    return this.client._call(InsuranceApi, (api, init) => api.listInsurancePolicies(query, init), options);
  }
}

/** `client.rates` */
export class RatesResource {
  constructor(private readonly client: Roamify) {}

  /** Get supported currencies. `GET /api/currencies` (getCurrencies). */
  listCurrencies(options?: RequestOptions): Promise<CurrenciesResponse> {
    return this.client._call(ExchangeRatesApi, (api, init) => api.getCurrencies(init), options);
  }

  /** Get exchange rates. `GET /api/rates` (getExchangeRates). */
  get(query: GetExchangeRatesRequest = {}, options?: RequestOptions): Promise<ExchangeRatesResponse> {
    return this.client._call(ExchangeRatesApi, (api, init) => api.getExchangeRates(query, init), options);
  }
}

/** `client.affiliate` */
export class AffiliateResource {
  constructor(private readonly client: Roamify) {}

  /** List packages with your affiliate referral links. `GET /api/esim/{partnerSlug}/packages` (getAffiliatePackages). */
  listLinks(partnerSlug: string, query: Omit<GetAffiliatePackagesRequest, "partnerSlug"> = {}, options?: RequestOptions): Promise<AffiliatePackagesResponse> {
    return this.client._call(AffiliateApi, (api, init) => api.getAffiliatePackages({ partnerSlug, ...query }, init), options);
  }
}

