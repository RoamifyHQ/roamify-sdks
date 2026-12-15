/* tslint:disable */
/* eslint-disable */
/**
 * 
 * @export
 * @interface AffiliateCountry
 */
export interface AffiliateCountry {
    /**
     * 
     * @type {string}
     * @memberof AffiliateCountry
     */
    id?: string | null;
    /**
     * The name of the country.
     * @type {string}
     * @memberof AffiliateCountry
     */
    countryName?: string | null;
    /**
     * 
     * @type {string}
     * @memberof AffiliateCountry
     */
    countryCode?: string | null;
    /**
     * 
     * @type {string}
     * @memberof AffiliateCountry
     */
    region?: string | null;
    /**
     * The packages available for the destination.
     * @type {Array<AffiliatePackage>}
     * @memberof AffiliateCountry
     */
    packages?: Array<AffiliatePackage>;
    /**
     * 
     * @type {string}
     * @memberof AffiliateCountry
     */
    countrySlug?: string | null;
}
/**
 * Sent when an order is placed through your affiliate links.
 * @export
 * @interface AffiliateOrderEvent
 */
export interface AffiliateOrderEvent {
    /**
     * For affiliate events, this is `affiliate`.
     * @type {string}
     * @memberof AffiliateOrderEvent
     */
    eventCategory?: AffiliateOrderEventEventCategoryEnum;
    /**
     * For affiliate order events, this is `order`.
     * @type {string}
     * @memberof AffiliateOrderEvent
     */
    eventType?: AffiliateOrderEventEventTypeEnum;
    /**
     * 
     * @type {AffiliateOrderEventData}
     * @memberof AffiliateOrderEvent
     */
    data?: AffiliateOrderEventData;
}


/**
 * @export
 */
export const AffiliateOrderEventEventCategoryEnum = {
    Affiliate: 'affiliate'
} as const;
export type AffiliateOrderEventEventCategoryEnum = typeof AffiliateOrderEventEventCategoryEnum[keyof typeof AffiliateOrderEventEventCategoryEnum];

/**
 * @export
 */
export const AffiliateOrderEventEventTypeEnum = {
    Order: 'order'
} as const;
export type AffiliateOrderEventEventTypeEnum = typeof AffiliateOrderEventEventTypeEnum[keyof typeof AffiliateOrderEventEventTypeEnum];

/**
 * 
 * @export
 * @interface AffiliateOrderEventData
 */
export interface AffiliateOrderEventData {
    /**
     * The time when the event was triggered, in unix timestamp format (seconds since epoch).
     * @type {number}
     * @memberof AffiliateOrderEventData
     */
    timestamp?: number;
    /**
     * The name of the affiliate partner.
     * @type {string}
     * @memberof AffiliateOrderEventData
     */
    partnerName?: string;
    /**
     * The unique identifier of the affiliate account.
     * @type {string}
     * @memberof AffiliateOrderEventData
     */
    partnerId?: string;
    /**
     * The commission rate for the order, expressed as a percentage.
     * @type {number}
     * @memberof AffiliateOrderEventData
     */
    commissionRate?: number;
    /**
     * The total commission amount earned from the order.
     * @type {number}
     * @memberof AffiliateOrderEventData
     */
    commissionAmount?: number;
    /**
     * 
     * @type {AffiliateOrderEventDataOrderData}
     * @memberof AffiliateOrderEventData
     */
    orderData?: AffiliateOrderEventDataOrderData;
}
/**
 * 
 * @export
 * @interface AffiliateOrderEventDataOrderData
 */
export interface AffiliateOrderEventDataOrderData {
    /**
     * The unique identifier of the order.
     * @type {string}
     * @memberof AffiliateOrderEventDataOrderData
     */
    orderId?: string;
    /**
     * The total amount of the order.
     * @type {number}
     * @memberof AffiliateOrderEventDataOrderData
     */
    orderTotal?: number;
    /**
     * The adjusted total amount of the order after any redeemable credits or adjustments.
     * @type {number}
     * @memberof AffiliateOrderEventDataOrderData
     */
    orderAdjustment?: number;
    /**
     * The subtotal amount of the order before any discounts.
     * @type {number}
     * @memberof AffiliateOrderEventDataOrderData
     */
    orderSubtotal?: number;
    /**
     * The discount applied to the order, if any.
     * @type {number}
     * @memberof AffiliateOrderEventDataOrderData
     */
    orderDiscount?: number;
    /**
     * The currency of the order, in ISO 4217 format (e.g., USD, EUR).
     * @type {string}
     * @memberof AffiliateOrderEventDataOrderData
     */
    orderCurrency?: string;
    /**
     * The status of the order. Possible values include `completed`, `pending`, `failed` and `refunded`.
     * @type {string}
     * @memberof AffiliateOrderEventDataOrderData
     */
    orderStatus?: string;
    /**
     * Items included in the order.
     * @type {Array<AffiliateOrderEventDataOrderDataOrderItemsInner>}
     * @memberof AffiliateOrderEventDataOrderData
     */
    orderItems?: Array<AffiliateOrderEventDataOrderDataOrderItemsInner>;
}
/**
 * 
 * @export
 * @interface AffiliateOrderEventDataOrderDataOrderItemsInner
 */
export interface AffiliateOrderEventDataOrderDataOrderItemsInner {
    /**
     * The unique identifier of the item.
     * @type {string}
     * @memberof AffiliateOrderEventDataOrderDataOrderItemsInner
     */
    itemId?: string;
    /**
     * The name of the item.
     * @type {string}
     * @memberof AffiliateOrderEventDataOrderDataOrderItemsInner
     */
    itemName?: string;
    /**
     * The quantity of the item ordered.
     * @type {number}
     * @memberof AffiliateOrderEventDataOrderDataOrderItemsInner
     */
    itemQuantity?: number;
    /**
     * The price of the item in USD.
     * @type {number}
     * @memberof AffiliateOrderEventDataOrderDataOrderItemsInner
     */
    itemPrice?: number;
}
/**
 * 
 * @export
 * @interface AffiliatePackage
 */
export interface AffiliatePackage {
    /**
     * 
     * @type {string}
     * @memberof AffiliatePackage
     */
    id?: string | null;
    /**
     * 
     * @type {string}
     * @memberof AffiliatePackage
     */
    name?: string | null;
    /**
     * 
     * @type {number}
     * @memberof AffiliatePackage
     */
    price?: number | null;
    /**
     * 
     * @type {number}
     * @memberof AffiliatePackage
     */
    validity?: number | null;
    /**
     * 
     * @type {string}
     * @memberof AffiliatePackage
     */
    plan?: string | null;
    /**
     * 
     * @type {number}
     * @memberof AffiliatePackage
     */
    dataAmount?: number | null;
    /**
     * 
     * @type {string}
     * @memberof AffiliatePackage
     */
    dataUnit?: string | null;
    /**
     * 
     * @type {string}
     * @memberof AffiliatePackage
     */
    data?: string | null;
    /**
     * 
     * @type {boolean}
     * @memberof AffiliatePackage
     */
    isUnlimited?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof AffiliatePackage
     */
    isActivated?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof AffiliatePackage
     */
    withKyc?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof AffiliatePackage
     */
    withTopUp?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof AffiliatePackage
     */
    withSMS?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof AffiliatePackage
     */
    withCall?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof AffiliatePackage
     */
    withHotspot?: boolean | null;
    /**
     * 
     * @type {string}
     * @memberof AffiliatePackage
     */
    smsUnit?: string | null;
    /**
     * 
     * @type {string}
     * @memberof AffiliatePackage
     */
    callUnit?: string | null;
    /**
     * 
     * @type {string}
     * @memberof AffiliatePackage
     */
    smsLabel?: string | null;
    /**
     * 
     * @type {string}
     * @memberof AffiliatePackage
     */
    callLabel?: string | null;
    /**
     * 
     * @type {number}
     * @memberof AffiliatePackage
     */
    smsAmount?: number | null;
    /**
     * 
     * @type {number}
     * @memberof AffiliatePackage
     */
    callAmount?: number | null;
    /**
     * 
     * @type {Array<string>}
     * @memberof AffiliatePackage
     */
    coverages?: Array<string>;
    /**
     * 
     * @type {Array<string>}
     * @memberof AffiliatePackage
     */
    networks?: Array<string>;
    /**
     * 
     * @type {Array<Signal>}
     * @memberof AffiliatePackage
     */
    signals?: Array<Signal> | null;
    /**
     * The referral link for the package, which includes your unique identifier.
     * @type {string}
     * @memberof AffiliatePackage
     */
    link?: string;
    /**
     * Your referral link to the package's own page on getroamify.com.
     * @type {string}
     * @memberof AffiliatePackage
     */
    planLink?: string;
    /**
     * Price in each supported currency, keyed by currency code (only `USD` if rates are unavailable).
     * @type {{ [key: string]: number; }}
     * @memberof AffiliatePackage
     */
    prices?: { [key: string]: number; };
    /**
     * 
     * @type {boolean}
     * @memberof AffiliatePackage
     */
    withThrottle?: boolean;
    /**
     * 
     * @type {Throttle}
     * @memberof AffiliatePackage
     */
    throttle?: Throttle;
    /**
     * SMS label. Only when `withSMS` is `true`.
     * @type {string}
     * @memberof AffiliatePackage
     */
    sms?: string | null;
    /**
     * Call label. Only when `withCall` is `true`.
     * @type {string}
     * @memberof AffiliatePackage
     */
    call?: string | null;
}
/**
 * 
 * @export
 * @interface AffiliatePackagesData
 */
export interface AffiliatePackagesData {
    /**
     * 
     * @type {Array<AffiliateCountry>}
     * @memberof AffiliatePackagesData
     */
    packages?: Array<AffiliateCountry>;
}
/**
 * Packages you can promote, grouped by destination.
 * @export
 * @interface AffiliatePackagesResponse
 */
export interface AffiliatePackagesResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof AffiliatePackagesResponse
     */
    status?: string;
    /**
     * 
     * @type {AffiliatePackagesData}
     * @memberof AffiliatePackagesResponse
     */
    data?: AffiliatePackagesData;
}
/**
 * 
 * @export
 * @interface Apn
 */
export interface Apn {
    /**
     * 
     * @type {boolean}
     * @memberof Apn
     */
    apnAutomatic?: boolean | null;
    /**
     * 
     * @type {string}
     * @memberof Apn
     */
    apnName?: string | null;
    /**
     * 
     * @type {string}
     * @memberof Apn
     */
    apnUsername?: string | null;
    /**
     * 
     * @type {string}
     * @memberof Apn
     */
    apnPassword?: string | null;
}
/**
 * Send exactly one of `esimId` and `referenceId` (both or neither answers `400`).
 * @export
 * @interface ApplyEsimProfileRequest
 */
export interface ApplyEsimProfileRequest {
    /**
     * Generates the profile of one eSIM. Response `data` is one eSIM.
     * @type {string}
     * @memberof ApplyEsimProfileRequest
     */
    esimId?: string;
    /**
     * Generates the profiles of every eSIM of the order created with this `referenceId`. Response `data` is an array.
     * @type {string}
     * @memberof ApplyEsimProfileRequest
     */
    referenceId?: string;
    /**
     * Travel start date, `YYYY-MM-DD`, at least two days after today. Required when the package's `requirements.travelDate` is `true`; ignored otherwise.
     * @type {string}
     * @memberof ApplyEsimProfileRequest
     */
    startDate?: string;
}
/**
 * Generated eSIM profile(s).
 * @export
 * @interface ApplyEsimProfileResponse
 */
export interface ApplyEsimProfileResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof ApplyEsimProfileResponse
     */
    status?: string;
    /**
     * One eSIM when you sent `esimId`; an array of eSIMs when you sent `referenceId`. Returned as plain JSON.
     * @type {any}
     * @memberof ApplyEsimProfileResponse
     */
    data?: any | null;
}
/**
 * 
 * @export
 * @interface ApplyInsuranceRequest
 */
export interface ApplyInsuranceRequest {
    /**
     * The ID of the reserved policy, returned by `POST /api/insurance/order`.
     * @type {string}
     * @memberof ApplyInsuranceRequest
     */
    policyId: string;
    /**
     * The coverage start date in `DD/MM/YYYY` format. At least 1 day in the future; coverage cannot start today.
     * @type {string}
     * @memberof ApplyInsuranceRequest
     */
    startDate: string;
    /**
     * The coverage end date in `DD/MM/YYYY` format. Must be strictly after `startDate` and fit within the purchased package's `day` allowance.
     * @type {string}
     * @memberof ApplyInsuranceRequest
     */
    endDate: string;
    /**
     * The traveller's mobile number: 8 to 15 digits, international format, no leading `+` (for example `966512345678`). Required on every apply call.
     * @type {string}
     * @memberof ApplyInsuranceRequest
     */
    mobile: string;
    /**
     * The traveller's email address. Required on every apply call.
     * @type {string}
     * @memberof ApplyInsuranceRequest
     */
    email: string;
    /**
     * 
     * @type {InsuranceInsurer}
     * @memberof ApplyInsuranceRequest
     */
    insurer: InsuranceInsurer;
}
/**
 * 
 * @export
 * @interface Balance
 */
export interface Balance {
    /**
     * Remaining balance of your funds.
     * @type {number}
     * @memberof Balance
     */
    balance?: number;
    /**
     * 
     * @type {string}
     * @memberof Balance
     */
    currency?: string;
}
/**
 * Your balance.
 * @export
 * @interface BalanceResponse
 */
export interface BalanceResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof BalanceResponse
     */
    status?: string;
    /**
     * 
     * @type {Balance}
     * @memberof BalanceResponse
     */
    data?: Balance;
}
/**
 * 
 * @export
 * @interface BulkRefundData
 */
export interface BulkRefundData {
    /**
     * 
     * @type {BulkRefundSummary}
     * @memberof BulkRefundData
     */
    summary?: BulkRefundSummary;
    /**
     * 
     * @type {Array<BulkRefundResult>}
     * @memberof BulkRefundData
     */
    results?: Array<BulkRefundResult>;
}
/**
 * For `productType` `esim`, send exactly one of `iccid` and `esimId`. `notes` (10 to 1000 characters) is required when `reason` is `OTHER`.
 * @export
 * @interface BulkRefundEntry
 */
export interface BulkRefundEntry {
    /**
     * Provide exactly one of `iccid` or `esimId`.
     * @type {string}
     * @memberof BulkRefundEntry
     */
    iccid?: string;
    /**
     * Provide exactly one of `iccid` or `esimId`.
     * @type {string}
     * @memberof BulkRefundEntry
     */
    esimId?: string;
    /**
     * 
     * @type {RefundReason}
     * @memberof BulkRefundEntry
     */
    reason: RefundReason;
    /**
     * Up to 1000 characters. Required, at least 10 characters, when `reason` is `OTHER`.
     * @type {string}
     * @memberof BulkRefundEntry
     */
    notes?: string;
}


/**
 * 
 * @export
 * @interface BulkRefundError
 */
export interface BulkRefundError {
    /**
     * 
     * @type {string}
     * @memberof BulkRefundError
     */
    code?: string;
    /**
     * 
     * @type {string}
     * @memberof BulkRefundError
     */
    message?: string;
    /**
     * 
     * @type {Array<RefundIssue>}
     * @memberof BulkRefundError
     */
    reasons?: Array<RefundIssue>;
    /**
     * 
     * @type {string}
     * @memberof BulkRefundError
     */
    refundId?: string;
}
/**
 * One result per entry.
 * @export
 * @interface BulkRefundResponse
 */
export interface BulkRefundResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof BulkRefundResponse
     */
    status?: string;
    /**
     * 
     * @type {BulkRefundData}
     * @memberof BulkRefundResponse
     */
    data?: BulkRefundData;
}
/**
 * 
 * @export
 * @interface BulkRefundResult
 */
export interface BulkRefundResult {
    /**
     * Position of the entry in the request.
     * @type {number}
     * @memberof BulkRefundResult
     */
    index?: number;
    /**
     * 
     * @type {string}
     * @memberof BulkRefundResult
     */
    iccid?: string;
    /**
     * 
     * @type {string}
     * @memberof BulkRefundResult
     */
    esimId?: string;
    /**
     * `CREATED`, `FAILED` or `DUPLICATE`.
     * @type {string}
     * @memberof BulkRefundResult
     */
    status?: string;
    /**
     * 
     * @type {RefundRequest}
     * @memberof BulkRefundResult
     */
    refund?: RefundRequest;
    /**
     * 
     * @type {BulkRefundError}
     * @memberof BulkRefundResult
     */
    error?: BulkRefundError;
    /**
     * For `DUPLICATE`: the index of the entry that was kept.
     * @type {number}
     * @memberof BulkRefundResult
     */
    duplicateOf?: number;
}
/**
 * 
 * @export
 * @interface BulkRefundSummary
 */
export interface BulkRefundSummary {
    /**
     * 
     * @type {number}
     * @memberof BulkRefundSummary
     */
    requested?: number;
    /**
     * 
     * @type {number}
     * @memberof BulkRefundSummary
     */
    created?: number;
    /**
     * 
     * @type {number}
     * @memberof BulkRefundSummary
     */
    failed?: number;
    /**
     * 
     * @type {number}
     * @memberof BulkRefundSummary
     */
    duplicates?: number;
}
/**
 * 
 * @export
 * @interface CompatibleDevice
 */
export interface CompatibleDevice {
    /**
     * 
     * @type {string}
     * @memberof CompatibleDevice
     */
    model?: string | null;
    /**
     * 
     * @type {string}
     * @memberof CompatibleDevice
     */
    deviceType?: string | null;
    /**
     * 
     * @type {string}
     * @memberof CompatibleDevice
     */
    os?: string | null;
    /**
     * 
     * @type {string}
     * @memberof CompatibleDevice
     */
    brand?: string | null;
    /**
     * 
     * @type {string}
     * @memberof CompatibleDevice
     */
    name?: string | null;
}
/**
 * eSIM-compatible devices.
 * @export
 * @interface CompatibleDevicesResponse
 */
export interface CompatibleDevicesResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof CompatibleDevicesResponse
     */
    status?: string;
    /**
     * 
     * @type {Array<CompatibleDevice>}
     * @memberof CompatibleDevicesResponse
     */
    data?: Array<CompatibleDevice>;
}
/**
 * 
 * @export
 * @interface CreateBulkRefundRequest
 */
export interface CreateBulkRefundRequest {
    /**
     * What is refunded. Only `esim` is supported for now. It applies to every entry.
     * @type {string}
     * @memberof CreateBulkRefundRequest
     */
    productType: string;
    /**
     * Between 1 and 20 entries.
     * @type {Array<BulkRefundEntry>}
     * @memberof CreateBulkRefundRequest
     */
    refunds: Array<BulkRefundEntry>;
}
/**
 * Send exactly one of `iccid` and `esimId` (both or neither answers `400`).
 * @export
 * @interface CreateEsimLinkRequest
 */
export interface CreateEsimLinkRequest {
    /**
     * The ICCID of the eSIM.
     * @type {string}
     * @memberof CreateEsimLinkRequest
     */
    iccid?: string;
    /**
     * The ID of the eSIM.
     * @type {string}
     * @memberof CreateEsimLinkRequest
     */
    esimId?: string;
}
/**
 * Body of `POST /api/esim/order` and `POST /api/esim/order/instant`. No other fields are accepted: `startDate` is rejected with `400`.
 * @export
 * @interface CreateEsimOrderRequest
 */
export interface CreateEsimOrderRequest {
    /**
     * The eSIMs to buy. At least one item; total quantity at most 5.
     * @type {Array<OrderItemInput>}
     * @memberof CreateEsimOrderRequest
     */
    items: Array<OrderItemInput>;
    /**
     * Your own ID for the order. Optional, but must be unique in your account (`409` if reused).
     * @type {string}
     * @memberof CreateEsimOrderRequest
     */
    referenceId?: string;
}
/**
 * 
 * @export
 * @interface CreateInsuranceOrderItem
 */
export interface CreateInsuranceOrderItem {
    /**
     * The ID of the insurance package. Must start with `insurance-`.
     * @type {string}
     * @memberof CreateInsuranceOrderItem
     */
    packageId: string;
    /**
     * Policies to reserve for this package. Total across items at most 5.
     * @type {number}
     * @memberof CreateInsuranceOrderItem
     */
    quantity: number;
}
/**
 * 
 * @export
 * @interface CreateInsuranceOrderRequest
 */
export interface CreateInsuranceOrderRequest {
    /**
     * 
     * @type {Array<CreateInsuranceOrderItem>}
     * @memberof CreateInsuranceOrderRequest
     */
    items: Array<CreateInsuranceOrderItem>;
    /**
     * Your own ID for the order. Must be unique in your account (`409` if reused).
     * @type {string}
     * @memberof CreateInsuranceOrderRequest
     */
    referenceId?: string;
}
/**
 * For `productType` `esim`, send exactly one of `iccid` and `esimId`. `notes` (10 to 1000 characters) is required when `reason` is `OTHER`.
 * @export
 * @interface CreateRefundRequest
 */
export interface CreateRefundRequest {
    /**
     * What is refunded. Only `esim` is supported (anything else answers `422`).
     * @type {string}
     * @memberof CreateRefundRequest
     */
    productType: string;
    /**
     * Use `iccid` for an eSIM that was redeemed. Provide exactly one of `iccid` or `esimId`.
     * @type {string}
     * @memberof CreateRefundRequest
     */
    iccid?: string;
    /**
     * Use `esimId` for an eSIM that has no ICCID yet, such as a bundle that was never assigned. Provide exactly one of `iccid` or `esimId`.
     * @type {string}
     * @memberof CreateRefundRequest
     */
    esimId?: string;
    /**
     * 
     * @type {RefundReason}
     * @memberof CreateRefundRequest
     */
    reason: RefundReason;
    /**
     * Up to 1000 characters. Required, at least 10 characters, when `reason` is `OTHER`.
     * @type {string}
     * @memberof CreateRefundRequest
     */
    notes?: string;
}


/**
 * The refund request was received.
 * @export
 * @interface CreateRefundResponse
 */
export interface CreateRefundResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof CreateRefundResponse
     */
    status?: string;
    /**
     * 
     * @type {CreatedRefundRequest}
     * @memberof CreateRefundResponse
     */
    data?: CreatedRefundRequest;
    /**
     * 
     * @type {string}
     * @memberof CreateRefundResponse
     */
    message?: string;
}
/**
 * 
 * @export
 * @interface CreateTopUpOrderRequest
 */
export interface CreateTopUpOrderRequest {
    /**
     * The ICCID of the eSIM to top up.
     * @type {string}
     * @memberof CreateTopUpOrderRequest
     */
    iccid: string;
    /**
     * The `packageId` of a compatible top-up package (`GET /api/esim/topup/packages`).
     * @type {string}
     * @memberof CreateTopUpOrderRequest
     */
    packageId: string;
    /**
     * Your own ID for the order. Must be unique in your account (`409` if reused).
     * @type {string}
     * @memberof CreateTopUpOrderRequest
     */
    referenceId?: string;
}
/**
 * 
 * @export
 * @interface CreateVouchersData
 */
export interface CreateVouchersData {
    /**
     * The reference ID you sent, or an empty string if you did not send one.
     * @type {string}
     * @memberof CreateVouchersData
     */
    referenceId?: string;
    /**
     * How many vouchers you asked for.
     * @type {number}
     * @memberof CreateVouchersData
     */
    requestedQuantity?: number;
    /**
     * How many vouchers were actually created.
     * @type {number}
     * @memberof CreateVouchersData
     */
    quantity?: number;
    /**
     * The vouchers that were created.
     * @type {Array<Voucher>}
     * @memberof CreateVouchersData
     */
    vouchers?: Array<Voucher>;
}
/**
 * 
 * @export
 * @interface CreateVouchersRequest
 */
export interface CreateVouchersRequest {
    /**
     * The ID of the eSIM package to mint vouchers for. It must be one of the packages your API key is allowed to mint.
     * @type {string}
     * @memberof CreateVouchersRequest
     */
    packageId: string;
    /**
     * How many vouchers to mint. A whole number between 1 and 10.
     * @type {number}
     * @memberof CreateVouchersRequest
     */
    quantity?: number;
    /**
     * Your own identifier for this batch. It must not have been used for a previous batch.
     * @type {string}
     * @memberof CreateVouchersRequest
     */
    referenceId?: string;
    /**
     * A free-text note stored on every voucher in the batch. May be an empty string.
     * @type {string}
     * @memberof CreateVouchersRequest
     */
    notes?: string;
}
/**
 * The vouchers created.
 * @export
 * @interface CreateVouchersResponse
 */
export interface CreateVouchersResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof CreateVouchersResponse
     */
    status?: string;
    /**
     * 
     * @type {CreateVouchersData}
     * @memberof CreateVouchersResponse
     */
    data?: CreateVouchersData;
}
/**
 * 
 * @export
 * @interface CreatedRefundRequest
 */
export interface CreatedRefundRequest {
    /**
     * The ID of the request.
     * @type {string}
     * @memberof CreatedRefundRequest
     */
    refundId?: string;
    /**
     * `PENDING`, `PROCESSING`, `REFUNDED`, `REJECTED` or `CANCELLED`.
     * @type {string}
     * @memberof CreatedRefundRequest
     */
    status?: string;
    /**
     * Always `esim` for now.
     * @type {string}
     * @memberof CreatedRefundRequest
     */
    productType?: string;
    /**
     * 
     * @type {RefundItem}
     * @memberof CreatedRefundRequest
     */
    item?: RefundItem;
    /**
     * The reason you sent. See `RefundReason`.
     * @type {string}
     * @memberof CreatedRefundRequest
     */
    reason?: string;
    /**
     * Your notes.
     * @type {string}
     * @memberof CreatedRefundRequest
     */
    notes?: string;
    /**
     * The amount refunded, in `currency`. `null` until the request is `REFUNDED`.
     * @type {number}
     * @memberof CreatedRefundRequest
     */
    amount?: number | null;
    /**
     * The currency of `amount`.
     * @type {string}
     * @memberof CreatedRefundRequest
     */
    currency?: string | null;
    /**
     * The amount credited to your balance in USD, for orders paid with your balance.
     * @type {number}
     * @memberof CreatedRefundRequest
     */
    balanceCreditUsd?: number | null;
    /**
     * 
     * @type {RefundTransaction}
     * @memberof CreatedRefundRequest
     */
    transaction?: RefundTransaction | null;
    /**
     * Why support rejected it: `DATA_USED`, `ESIM_ACTIVATED`, `OUTSIDE_REFUND_WINDOW`, `ESIM_EXPIRED`, `NETWORK_CONDITIONS_ONLY`, `INSUFFICIENT_INFORMATION`, `DUPLICATE_REQUEST` or `OTHER`; null unless rejected.
     * @type {string}
     * @memberof CreatedRefundRequest
     */
    rejectionReason?: string | null;
    /**
     * Support's explanation, when given.
     * @type {string}
     * @memberof CreatedRefundRequest
     */
    rejectionNote?: string | null;
    /**
     * Unix timestamp in seconds.
     * @type {number}
     * @memberof CreatedRefundRequest
     */
    createdAt?: number | null;
    /**
     * Unix timestamp in seconds.
     * @type {number}
     * @memberof CreatedRefundRequest
     */
    updatedAt?: number | null;
    /**
     * Unix timestamp in seconds.
     * @type {number}
     * @memberof CreatedRefundRequest
     */
    processedAt?: number | null;
    /**
     * Unix timestamp in seconds.
     * @type {number}
     * @memberof CreatedRefundRequest
     */
    cancelledAt?: number | null;
    /**
     * Status changes, oldest first.
     * @type {Array<RefundHistoryEntry>}
     * @memberof CreatedRefundRequest
     */
    history?: Array<RefundHistoryEntry>;
    /**
     * 
     * @type {RefundTracking}
     * @memberof CreatedRefundRequest
     */
    tracking?: RefundTracking;
}
/**
 * Supported currencies.
 * @export
 * @interface CurrenciesResponse
 */
export interface CurrenciesResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof CurrenciesResponse
     */
    status?: string;
    /**
     * 
     * @type {Array<Currency>}
     * @memberof CurrenciesResponse
     */
    data?: Array<Currency>;
}
/**
 * 
 * @export
 * @interface Currency
 */
export interface Currency {
    /**
     * 
     * @type {string}
     * @memberof Currency
     */
    name?: string | null;
    /**
     * 
     * @type {string}
     * @memberof Currency
     */
    code?: string | null;
    /**
     * 
     * @type {string}
     * @memberof Currency
     */
    symbol?: string | null;
}
/**
 * Error body. Most errors are `{"message": "...", "status": "failed"}`. A query parameter or body field that fails validation, or an unexpected server error, answers `{"error": "..."}` instead. Refund endpoints add `code` (see `RefundError`). Every field is optional so one model covers all forms: branch on the HTTP status first.
 * @export
 * @interface ErrorResponse
 */
export interface ErrorResponse {
    /**
     * Human-readable error message.
     * @type {string}
     * @memberof ErrorResponse
     */
    message?: string;
    /**
     * `failed`.
     * @type {string}
     * @memberof ErrorResponse
     */
    status?: string;
    /**
     * Machine-readable error code, when the endpoint sends one.
     * @type {string}
     * @memberof ErrorResponse
     */
    code?: string;
    /**
     * Validation or unexpected-error message (validation text such as `"packageId" is required`).
     * @type {string}
     * @memberof ErrorResponse
     */
    error?: string;
}
/**
 * 
 * @export
 * @interface Esim
 */
export interface Esim {
    /**
     * The eSIM ID (`esimId`).
     * @type {string}
     * @memberof Esim
     */
    id?: string | null;
    /**
     * 
     * @type {string}
     * @memberof Esim
     */
    iccid?: string | null;
    /**
     * eSIM status, for example `NEW`, `READY`, `INSTALLED`, `REVOKED`, `EXPIRED` or `UNKNOWN`.
     * @type {string}
     * @memberof Esim
     */
    status?: string | null;
    /**
     * 
     * @type {string}
     * @memberof Esim
     */
    activation?: string | null;
    /**
     * Whether the eSIM supports top-up.
     * @type {boolean}
     * @memberof Esim
     */
    withTopUp?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof Esim
     */
    withHotspot?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof Esim
     */
    withDataRoaming?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof Esim
     */
    withDestinationInstall?: boolean | null;
    /**
     * If `false`, usage check is not supported; find instructions in the `notes` property.
     * @type {boolean}
     * @memberof Esim
     */
    withUsageCheck?: boolean;
    /**
     * 
     * @type {EsimProfile}
     * @memberof Esim
     */
    esim?: EsimProfile;
    /**
     * 
     * @type {Apn}
     * @memberof Esim
     */
    apn?: Apn;
    /**
     * 
     * @type {EsimDataInfo}
     * @memberof Esim
     */
    data?: EsimDataInfo;
    /**
     * 
     * @type {EsimCallInfo}
     * @memberof Esim
     */
    call?: EsimCallInfo;
    /**
     * 
     * @type {EsimSmsInfo}
     * @memberof Esim
     */
    sms?: EsimSmsInfo;
    /**
     * Extra instructions for this eSIM. Show them to your customer.
     * @type {Array<string>}
     * @memberof Esim
     */
    notes?: Array<string>;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof Esim
     */
    createdAt?: number | null;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof Esim
     */
    updatedAt?: number | null;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof Esim
     */
    expiredAt?: number | null;
    /**
     * 
     * @type {PackageRequirements}
     * @memberof Esim
     */
    requirements?: PackageRequirements;
}
/**
 * 
 * @export
 * @interface EsimCallInfo
 */
export interface EsimCallInfo {
    /**
     * 
     * @type {boolean}
     * @memberof EsimCallInfo
     */
    withCall?: boolean | null;
    /**
     * 
     * @type {string}
     * @memberof EsimCallInfo
     */
    callType?: string | null;
}
/**
 * 
 * @export
 * @interface EsimCountriesData
 */
export interface EsimCountriesData {
    /**
     * 
     * @type {Array<EsimCountry>}
     * @memberof EsimCountriesData
     */
    countries?: Array<EsimCountry>;
}
/**
 * Supported eSIM destinations.
 * @export
 * @interface EsimCountriesResponse
 */
export interface EsimCountriesResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof EsimCountriesResponse
     */
    status?: string;
    /**
     * 
     * @type {EsimCountriesData}
     * @memberof EsimCountriesResponse
     */
    data?: EsimCountriesData;
}
/**
 * 
 * @export
 * @interface EsimCountry
 */
export interface EsimCountry {
    /**
     * Country or region code. Use it as `countryCode` on `GET /api/esim/packages`.
     * @type {string}
     * @memberof EsimCountry
     */
    code?: string;
    /**
     * Country or region name. Use it as `country` on `GET /api/esim/packages`.
     * @type {string}
     * @memberof EsimCountry
     */
    name?: string;
    /**
     * Geography scope of the entry.
     * @type {string}
     * @memberof EsimCountry
     */
    geography?: string;
}
/**
 * A destination with its eSIM packages.
 * @export
 * @interface EsimCountryPackages
 */
export interface EsimCountryPackages {
    /**
     * 
     * @type {string}
     * @memberof EsimCountryPackages
     */
    id?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimCountryPackages
     */
    countryName?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimCountryPackages
     */
    countryCode?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimCountryPackages
     */
    countrySlug?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimCountryPackages
     */
    region?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimCountryPackages
     */
    geography?: string | null;
    /**
     * 
     * @type {number}
     * @memberof EsimCountryPackages
     */
    minPrice?: number | null;
    /**
     * 
     * @type {number}
     * @memberof EsimCountryPackages
     */
    maxPrice?: number | null;
    /**
     * 
     * @type {string}
     * @memberof EsimCountryPackages
     */
    image?: string | null;
    /**
     * 
     * @type {Array<Signal>}
     * @memberof EsimCountryPackages
     */
    signals?: Array<Signal> | null;
    /**
     * 
     * @type {Array<EsimPackage>}
     * @memberof EsimCountryPackages
     */
    packages?: Array<EsimPackage>;
}
/**
 * 
 * @export
 * @interface EsimDataInfo
 */
export interface EsimDataInfo {
    /**
     * 
     * @type {boolean}
     * @memberof EsimDataInfo
     */
    isUnlimited?: boolean | null;
}
/**
 * 
 * @export
 * @interface EsimDataUsage
 */
export interface EsimDataUsage {
    /**
     * Day, `YYYYMMDD`.
     * @type {string}
     * @memberof EsimDataUsage
     */
    date?: string | null;
    /**
     * Data used that day.
     * @type {number}
     * @memberof EsimDataUsage
     */
    usage?: number | null;
    /**
     * 
     * @type {string}
     * @memberof EsimDataUsage
     */
    location?: string | null;
}
/**
 * 
 * @export
 * @interface EsimEvent
 */
export interface EsimEvent {
    /**
     * 
     * @type {string}
     * @memberof EsimEvent
     */
    iccid?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimEvent
     */
    eid?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimEvent
     */
    status?: string | null;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof EsimEvent
     */
    timeStamp?: number | null;
    /**
     * 
     * @type {string}
     * @memberof EsimEvent
     */
    dateTime?: string | null;
}
/**
 * Not wrapped in `status`/`data`. When no events are recorded yet the body is instead `{"status": "success", "message": "No events found", "data": []}`; this model has the fields of both forms.
 * @export
 * @interface EsimEvents
 */
export interface EsimEvents {
    /**
     * 
     * @type {string}
     * @memberof EsimEvents
     */
    iccid?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimEvents
     */
    esimId?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimEvents
     */
    referenceId?: string | null;
    /**
     * Lifecycle events of the eSIM.
     * @type {Array<EsimEvent>}
     * @memberof EsimEvents
     */
    events?: Array<EsimEvent>;
    /**
     * Location records, newest first.
     * @type {Array<EsimLocation>}
     * @memberof EsimEvents
     */
    locations?: Array<EsimLocation>;
    /**
     * 
     * @type {number}
     * @memberof EsimEvents
     */
    createdAt?: number | null;
    /**
     * 
     * @type {number}
     * @memberof EsimEvents
     */
    updatedAt?: number | null;
    /**
     * Only when no events are found: `success`.
     * @type {string}
     * @memberof EsimEvents
     */
    status?: string;
    /**
     * Only when no events are found: `No events found`.
     * @type {string}
     * @memberof EsimEvents
     */
    message?: string;
    /**
     * Only when no events are found: an empty array.
     * @type {Array<object>}
     * @memberof EsimEvents
     */
    data?: Array<object>;
}
/**
 * 
 * @export
 * @interface EsimLink
 */
export interface EsimLink {
    /**
     * 
     * @type {string}
     * @memberof EsimLink
     */
    iccid?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimLink
     */
    esimId?: string | null;
    /**
     * The eSIMs Link URL to share with your customer.
     * @type {string}
     * @memberof EsimLink
     */
    link?: string | null;
    /**
     * A WhatsApp message URL containing the link and access code.
     * @type {string}
     * @memberof EsimLink
     */
    whatsappLink?: string;
    /**
     * 
     * @type {string}
     * @memberof EsimLink
     */
    key?: string | null;
    /**
     * Access code the customer needs to open the link.
     * @type {string}
     * @memberof EsimLink
     */
    accessCode?: string | null;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof EsimLink
     */
    createdAt?: number | null;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof EsimLink
     */
    updatedAt?: number | null;
}
/**
 * The eSIMs Link of the eSIM.
 * @export
 * @interface EsimLinkResponse
 */
export interface EsimLinkResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof EsimLinkResponse
     */
    status?: string;
    /**
     * 
     * @type {EsimLink}
     * @memberof EsimLinkResponse
     */
    data?: EsimLink;
}
/**
 * A location record of the eSIM. Fields depend on the source; more keys than these can be present.
 * @export
 * @interface EsimLocation
 */
export interface EsimLocation {
    /**
     * 
     * @type {number}
     * @memberof EsimLocation
     */
    timeStamp?: number | null;
    /**
     * 
     * @type {string}
     * @memberof EsimLocation
     */
    dateTime?: string | null;
}
/**
 * 
 * @export
 * @interface EsimOrder
 */
export interface EsimOrder {
    /**
     * The ID of the order.
     * @type {string}
     * @memberof EsimOrder
     */
    id?: string | null;
    /**
     * Your reference ID. Present on create/top-up responses (empty string when none was sent) and on `GET /api/esim/order?referenceId=`; omitted on lookups by `orderId` and in `GET /api/esim/orders`.
     * @type {string}
     * @memberof EsimOrder
     */
    referenceId?: string;
    /**
     * 
     * @type {string}
     * @memberof EsimOrder
     */
    orderType?: string | null;
    /**
     * Order status: `PENDING`, `COMPLETED`, `ARCHIVED`, `CANCELLED`, `REFUNDED` or `REQUIRE_ACTION`.
     * @type {string}
     * @memberof EsimOrder
     */
    status?: string | null;
    /**
     * 
     * @type {number}
     * @memberof EsimOrder
     */
    total?: number | null;
    /**
     * 
     * @type {string}
     * @memberof EsimOrder
     */
    currency?: string;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof EsimOrder
     */
    createdAt?: number | null;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof EsimOrder
     */
    updatedAt?: number | null;
    /**
     * 
     * @type {Array<OrderItem>}
     * @memberof EsimOrder
     */
    items?: Array<OrderItem>;
}
/**
 * Present when an instant order was created but its eSIMs could not be generated because the package needs a travel date.
 * @export
 * @interface EsimOrderRecovery
 */
export interface EsimOrderRecovery {
    /**
     * 
     * @type {string}
     * @memberof EsimOrderRecovery
     */
    orderId?: string;
    /**
     * 
     * @type {string}
     * @memberof EsimOrderRecovery
     */
    referenceId?: string;
    /**
     * 
     * @type {string}
     * @memberof EsimOrderRecovery
     */
    hint?: string;
}
/**
 * An eSIM order.
 * @export
 * @interface EsimOrderResponse
 */
export interface EsimOrderResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof EsimOrderResponse
     */
    status?: string;
    /**
     * 
     * @type {EsimOrder}
     * @memberof EsimOrderResponse
     */
    data?: EsimOrder;
}
/**
 * 
 * @export
 * @interface EsimOrdersData
 */
export interface EsimOrdersData {
    /**
     * 
     * @type {Array<EsimOrder>}
     * @memberof EsimOrdersData
     */
    orders?: Array<EsimOrder>;
}
/**
 * Your API orders, newest first.
 * @export
 * @interface EsimOrdersResponse
 */
export interface EsimOrdersResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof EsimOrdersResponse
     */
    status?: string;
    /**
     * 
     * @type {EsimOrdersData}
     * @memberof EsimOrdersResponse
     */
    data?: EsimOrdersData;
}
/**
 * 
 * @export
 * @interface EsimPackage
 */
export interface EsimPackage {
    /**
     * The ID of the eSIM package. Use it when ordering.
     * @type {string}
     * @memberof EsimPackage
     */
    packageId?: string | null;
    /**
     * Display name of the package.
     * @type {string}
     * @memberof EsimPackage
     */
    _package?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimPackage
     */
    plan?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimPackage
     */
    activation?: string | null;
    /**
     * 
     * @type {number}
     * @memberof EsimPackage
     */
    day?: number | null;
    /**
     * 
     * @type {number}
     * @memberof EsimPackage
     */
    price?: number | null;
    /**
     * 
     * @type {boolean}
     * @memberof EsimPackage
     */
    isUnlimited?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof EsimPackage
     */
    isAPNAutomatic?: boolean | null;
    /**
     * 
     * @type {string}
     * @memberof EsimPackage
     */
    apn?: string | null;
    /**
     * 
     * @type {number}
     * @memberof EsimPackage
     */
    dataAmount?: number | null;
    /**
     * 
     * @type {string}
     * @memberof EsimPackage
     */
    dataUnit?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimPackage
     */
    callType?: string | null;
    /**
     * 
     * @type {number}
     * @memberof EsimPackage
     */
    callAmount?: number | null;
    /**
     * 
     * @type {string}
     * @memberof EsimPackage
     */
    callUnit?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimPackage
     */
    smsType?: string | null;
    /**
     * 
     * @type {number}
     * @memberof EsimPackage
     */
    smsAmount?: number | null;
    /**
     * 
     * @type {string}
     * @memberof EsimPackage
     */
    smsUnit?: string | null;
    /**
     * 
     * @type {boolean}
     * @memberof EsimPackage
     */
    withSMS?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof EsimPackage
     */
    withCall?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof EsimPackage
     */
    withHotspot?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof EsimPackage
     */
    withDataRoaming?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof EsimPackage
     */
    withDestinationInstall?: boolean | null;
    /**
     * If `false`, usage check is not supported; find instructions in the `notes` property.
     * @type {boolean}
     * @memberof EsimPackage
     */
    withUsageCheck?: boolean;
    /**
     * If `true`, throttling is in effect; find more info in the `throttle` property.
     * @type {boolean}
     * @memberof EsimPackage
     */
    withThrottle?: boolean;
    /**
     * 
     * @type {Throttle}
     * @memberof EsimPackage
     */
    throttle?: Throttle;
    /**
     * 
     * @type {PackageRequirements}
     * @memberof EsimPackage
     */
    requirements?: PackageRequirements | null;
    /**
     * Package notes.
     * @type {Array<string>}
     * @memberof EsimPackage
     */
    notes?: Array<string>;
    /**
     * `false` when the package's notes say there is no refund after the eSIM is generated.
     * @type {boolean}
     * @memberof EsimPackage
     */
    isRefundable?: boolean;
    /**
     * APN username, empty when none.
     * @type {string}
     * @memberof EsimPackage
     */
    apnUsername?: string;
    /**
     * APN password, empty when none.
     * @type {string}
     * @memberof EsimPackage
     */
    apnPassword?: string;
    /**
     * Country code where the data breaks out to the internet (derived from the APN), for example `GB`.
     * @type {string}
     * @memberof EsimPackage
     */
    ipBreakout?: string;
    /**
     * Whether the eSIM can be topped up later.
     * @type {boolean}
     * @memberof EsimPackage
     */
    withTopUp?: boolean | null;
    /**
     * 
     * @type {EsimPackageSocials}
     * @memberof EsimPackage
     */
    socials?: EsimPackageSocials;
}
/**
 * Per-app availability on this package's APN.
 * @export
 * @interface EsimPackageSocials
 */
export interface EsimPackageSocials {
    /**
     * 
     * @type {SocialAppAvailability}
     * @memberof EsimPackageSocials
     */
    tikTok?: SocialAppAvailability;
    /**
     * 
     * @type {SocialAppAvailability}
     * @memberof EsimPackageSocials
     */
    facebook?: SocialAppAvailability;
    /**
     * 
     * @type {SocialAppAvailability}
     * @memberof EsimPackageSocials
     */
    x?: SocialAppAvailability;
    /**
     * 
     * @type {SocialAppAvailability}
     * @memberof EsimPackageSocials
     */
    snapchat?: SocialAppAvailability;
    /**
     * 
     * @type {SocialAppAvailability}
     * @memberof EsimPackageSocials
     */
    google?: SocialAppAvailability;
    /**
     * 
     * @type {SocialAppAvailability}
     * @memberof EsimPackageSocials
     */
    telegram?: SocialAppAvailability;
    /**
     * 
     * @type {SocialAppAvailability}
     * @memberof EsimPackageSocials
     */
    chatgpt?: SocialAppAvailability;
    /**
     * 
     * @type {SocialAppAvailability}
     * @memberof EsimPackageSocials
     */
    gemini?: SocialAppAvailability;
    /**
     * 
     * @type {SocialAppAvailability}
     * @memberof EsimPackageSocials
     */
    claude?: SocialAppAvailability;
}
/**
 * 
 * @export
 * @interface EsimPackagesData
 */
export interface EsimPackagesData {
    /**
     * 
     * @type {Array<EsimCountryPackages>}
     * @memberof EsimPackagesData
     */
    packages?: Array<EsimCountryPackages>;
}
/**
 * Packages applied to the eSIM.
 * @export
 * @interface EsimPackagesHistoryResponse
 */
export interface EsimPackagesHistoryResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof EsimPackagesHistoryResponse
     */
    status?: string;
    /**
     * 
     * @type {Array<OrderItem>}
     * @memberof EsimPackagesHistoryResponse
     */
    data?: Array<OrderItem>;
}
/**
 * One page of eSIM destinations with their packages.
 * @export
 * @interface EsimPackagesResponse
 */
export interface EsimPackagesResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof EsimPackagesResponse
     */
    status?: string;
    /**
     * 
     * @type {EsimPackagesData}
     * @memberof EsimPackagesResponse
     */
    data?: EsimPackagesData;
    /**
     * 
     * @type {Pagination}
     * @memberof EsimPackagesResponse
     */
    pagination?: Pagination;
}
/**
 * Installation details of the eSIM profile.
 * @export
 * @interface EsimProfile
 */
export interface EsimProfile {
    /**
     * 
     * @type {string}
     * @memberof EsimProfile
     */
    lpaCode?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimProfile
     */
    smdpAddress?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimProfile
     */
    activationCode?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimProfile
     */
    qrCodeUrl?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimProfile
     */
    pin?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimProfile
     */
    puk?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimProfile
     */
    number?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimProfile
     */
    iosQuickInstall?: string;
    /**
     * 
     * @type {string}
     * @memberof EsimProfile
     */
    androidQuickInstall?: string;
    /**
     * Profile status; `PENDING` while it is still being generated.
     * @type {string}
     * @memberof EsimProfile
     */
    status?: string | null;
}
/**
 * One eSIM.
 * @export
 * @interface EsimResponse
 */
export interface EsimResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof EsimResponse
     */
    status?: string;
    /**
     * 
     * @type {Esim}
     * @memberof EsimResponse
     */
    data?: Esim;
}
/**
 * 
 * @export
 * @interface EsimSmsInfo
 */
export interface EsimSmsInfo {
    /**
     * 
     * @type {boolean}
     * @memberof EsimSmsInfo
     */
    withSMS?: boolean | null;
    /**
     * 
     * @type {string}
     * @memberof EsimSmsInfo
     */
    smsType?: string | null;
}
/**
 * Sent when an eSIM's status changes.
 * @export
 * @interface EsimStatusEvent
 */
export interface EsimStatusEvent {
    /**
     * For esim events, this is `esim`.
     * @type {string}
     * @memberof EsimStatusEvent
     */
    eventCategory?: EsimStatusEventEventCategoryEnum;
    /**
     * For esim status events, this is `status`.
     * @type {string}
     * @memberof EsimStatusEvent
     */
    eventType?: EsimStatusEventEventTypeEnum;
    /**
     * 
     * @type {EsimStatusEventData}
     * @memberof EsimStatusEvent
     */
    data?: EsimStatusEventData;
}


/**
 * @export
 */
export const EsimStatusEventEventCategoryEnum = {
    Esim: 'esim'
} as const;
export type EsimStatusEventEventCategoryEnum = typeof EsimStatusEventEventCategoryEnum[keyof typeof EsimStatusEventEventCategoryEnum];

/**
 * @export
 */
export const EsimStatusEventEventTypeEnum = {
    Status: 'status'
} as const;
export type EsimStatusEventEventTypeEnum = typeof EsimStatusEventEventTypeEnum[keyof typeof EsimStatusEventEventTypeEnum];

/**
 * 
 * @export
 * @interface EsimStatusEventData
 */
export interface EsimStatusEventData {
    /**
     * The time when the event was triggered, in unix timestamp format (seconds since epoch).
     * @type {number}
     * @memberof EsimStatusEventData
     */
    timestamp?: number;
    /**
     * The Integrated Circuit Card Identifier of the eSIM.
     * @type {string}
     * @memberof EsimStatusEventData
     */
    iccid?: string;
    /**
     * The unique identifier of the eSIM.
     * @type {string}
     * @memberof EsimStatusEventData
     */
    esimId?: string;
    /**
     * A custom referenceId provided by the user when creating the order, if applicable.
     * @type {string}
     * @memberof EsimStatusEventData
     */
    referenceId?: string;
    /**
     * The start time of the usage period, in unix timestamp format (seconds since epoch).
     * @type {number}
     * @memberof EsimStatusEventData
     */
    start?: number;
    /**
     * The end time of the usage period, in unix timestamp format (seconds since epoch).
     * @type {number}
     * @memberof EsimStatusEventData
     */
    end?: number;
    /**
     * The status of the eSIM. Possible values include `NEW` (newly generated, not yet installed), `INSTALLED`, `ACTIVATED`, `INACTIVE`, `DELETED`, `REVOKED`, `EXPIRED` and `UNKNOWN`.
     * @type {string}
     * @memberof EsimStatusEventData
     */
    status?: string;
}
/**
 * 
 * @export
 * @interface EsimUsage
 */
export interface EsimUsage {
    /**
     * 
     * @type {string}
     * @memberof EsimUsage
     */
    id?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimUsage
     */
    iccid?: string;
    /**
     * 
     * @type {string}
     * @memberof EsimUsage
     */
    status?: string | null;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof EsimUsage
     */
    startedAt?: number | null;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof EsimUsage
     */
    expiredAt?: number | null;
    /**
     * 
     * @type {number}
     * @memberof EsimUsage
     */
    allowedData?: number | null;
    /**
     * 
     * @type {number}
     * @memberof EsimUsage
     */
    remainingData?: number | null;
    /**
     * 
     * @type {number}
     * @memberof EsimUsage
     */
    allowedSms?: number | null;
    /**
     * 
     * @type {number}
     * @memberof EsimUsage
     */
    remainingSms?: number | null;
    /**
     * 
     * @type {number}
     * @memberof EsimUsage
     */
    allowedVoice?: number | null;
    /**
     * 
     * @type {number}
     * @memberof EsimUsage
     */
    remainingVoice?: number | null;
}
/**
 * 
 * @export
 * @interface EsimUsageDetails
 */
export interface EsimUsageDetails {
    /**
     * 
     * @type {string}
     * @memberof EsimUsageDetails
     */
    id?: string | null;
    /**
     * 
     * @type {string}
     * @memberof EsimUsageDetails
     */
    iccid?: string;
    /**
     * 
     * @type {string}
     * @memberof EsimUsageDetails
     */
    status?: string | null;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof EsimUsageDetails
     */
    startedAt?: number | null;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof EsimUsageDetails
     */
    expiredAt?: number | null;
    /**
     * 
     * @type {number}
     * @memberof EsimUsageDetails
     */
    allowedData?: number | null;
    /**
     * 
     * @type {number}
     * @memberof EsimUsageDetails
     */
    remainingData?: number | null;
    /**
     * 
     * @type {number}
     * @memberof EsimUsageDetails
     */
    allowedSms?: number | null;
    /**
     * 
     * @type {number}
     * @memberof EsimUsageDetails
     */
    remainingSms?: number | null;
    /**
     * 
     * @type {number}
     * @memberof EsimUsageDetails
     */
    allowedVoice?: number | null;
    /**
     * 
     * @type {number}
     * @memberof EsimUsageDetails
     */
    remainingVoice?: number | null;
    /**
     * Data used per day and location.
     * @type {Array<EsimDataUsage>}
     * @memberof EsimUsageDetails
     */
    dataUsages?: Array<EsimDataUsage> | null;
}
/**
 * eSIM usage with daily breakdown.
 * @export
 * @interface EsimUsageDetailsResponse
 */
export interface EsimUsageDetailsResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof EsimUsageDetailsResponse
     */
    status?: string;
    /**
     * 
     * @type {EsimUsageDetails}
     * @memberof EsimUsageDetailsResponse
     */
    data?: EsimUsageDetails;
}
/**
 * Sent for every activated eSIM every 4 hours, and when data usage reaches 25%, 50%, 75%, 90% and 100% of the total data allocation.
 * @export
 * @interface EsimUsageEvent
 */
export interface EsimUsageEvent {
    /**
     * For esim events, this is `esim`.
     * @type {string}
     * @memberof EsimUsageEvent
     */
    eventCategory?: EsimUsageEventEventCategoryEnum;
    /**
     * For esim usage events, this is `usage`.
     * @type {string}
     * @memberof EsimUsageEvent
     */
    eventType?: EsimUsageEventEventTypeEnum;
    /**
     * 
     * @type {EsimUsageEventData}
     * @memberof EsimUsageEvent
     */
    data?: EsimUsageEventData;
}


/**
 * @export
 */
export const EsimUsageEventEventCategoryEnum = {
    Esim: 'esim'
} as const;
export type EsimUsageEventEventCategoryEnum = typeof EsimUsageEventEventCategoryEnum[keyof typeof EsimUsageEventEventCategoryEnum];

/**
 * @export
 */
export const EsimUsageEventEventTypeEnum = {
    Usage: 'usage'
} as const;
export type EsimUsageEventEventTypeEnum = typeof EsimUsageEventEventTypeEnum[keyof typeof EsimUsageEventEventTypeEnum];

/**
 * 
 * @export
 * @interface EsimUsageEventData
 */
export interface EsimUsageEventData {
    /**
     * The time when the event was triggered, in unix timestamp format (seconds since epoch).
     * @type {number}
     * @memberof EsimUsageEventData
     */
    timestamp?: number;
    /**
     * The Integrated Circuit Card Identifier of the eSIM.
     * @type {string}
     * @memberof EsimUsageEventData
     */
    iccid?: string;
    /**
     * The unique identifier of the eSIM.
     * @type {string}
     * @memberof EsimUsageEventData
     */
    esimId?: string;
    /**
     * A custom referenceId provided by the user when creating the order, if applicable.
     * @type {string}
     * @memberof EsimUsageEventData
     */
    referenceId?: string;
    /**
     * The start time of the usage period, in unix timestamp format (seconds since epoch).
     * @type {number}
     * @memberof EsimUsageEventData
     */
    start?: number;
    /**
     * The end time of the usage period, in unix timestamp format (seconds since epoch).
     * @type {number}
     * @memberof EsimUsageEventData
     */
    end?: number;
    /**
     * The status of the eSIM. Possible values include `NEW` (newly generated, not yet installed), `INSTALLED`, `ACTIVATED`, `INACTIVE`, `DELETED`, `REVOKED`, `EXPIRED` and `UNKNOWN`.
     * @type {string}
     * @memberof EsimUsageEventData
     */
    status?: string;
    /**
     * The unique identifier of the eSIM package.
     * @type {string}
     * @memberof EsimUsageEventData
     */
    packageId?: string;
    /**
     * The name of the eSIM package.
     * @type {string}
     * @memberof EsimUsageEventData
     */
    packageName?: string;
    /**
     * The units used for data allocation, typically `MB`.
     * @type {string}
     * @memberof EsimUsageEventData
     */
    dataUnits?: string;
    /**
     * The units used for voice allocation, typically `minutes`.
     * @type {string}
     * @memberof EsimUsageEventData
     */
    voiceUnits?: string;
    /**
     * The units used for SMS allocation, typically `sms`.
     * @type {string}
     * @memberof EsimUsageEventData
     */
    smsUnits?: string;
    /**
     * 
     * @type {EsimUsageEventDataUsageData}
     * @memberof EsimUsageEventData
     */
    usageData?: EsimUsageEventDataUsageData;
    /**
     * Usage records.
     * @type {Array<EsimUsageEventDataUsageListInner>}
     * @memberof EsimUsageEventData
     */
    usageList?: Array<EsimUsageEventDataUsageListInner>;
}
/**
 * 
 * @export
 * @interface EsimUsageEventDataUsageData
 */
export interface EsimUsageEventDataUsageData {
    /**
     * Whether the data allocation is unlimited.
     * @type {boolean}
     * @memberof EsimUsageEventDataUsageData
     */
    isUnlimited?: boolean;
    /**
     * The total data allocation in megabytes (MB).
     * @type {number}
     * @memberof EsimUsageEventDataUsageData
     */
    allowedData?: number;
    /**
     * The remaining data allocation in megabytes (MB).
     * @type {number}
     * @memberof EsimUsageEventDataUsageData
     */
    remainingData?: number;
    /**
     * The total SMS allocation.
     * @type {number}
     * @memberof EsimUsageEventDataUsageData
     */
    allowedSms?: number;
    /**
     * The remaining SMS allocation.
     * @type {number}
     * @memberof EsimUsageEventDataUsageData
     */
    remainingSms?: number;
    /**
     * The total voice allocation in minutes.
     * @type {number}
     * @memberof EsimUsageEventDataUsageData
     */
    allowedVoice?: number;
    /**
     * The remaining voice allocation in minutes.
     * @type {number}
     * @memberof EsimUsageEventDataUsageData
     */
    remainingVoice?: number;
}
/**
 * 
 * @export
 * @interface EsimUsageEventDataUsageListInner
 */
export interface EsimUsageEventDataUsageListInner {
    /**
     * The date of the usage record in ISO 8601 format (YYYY-MM-DD).
     * @type {string}
     * @memberof EsimUsageEventDataUsageListInner
     */
    date?: string;
    /**
     * The amount of data used in megabytes (MB).
     * @type {number}
     * @memberof EsimUsageEventDataUsageListInner
     */
    dataUsed?: number;
    /**
     * The location where the usage occurred.
     * @type {string}
     * @memberof EsimUsageEventDataUsageListInner
     */
    location?: string;
}
/**
 * eSIM usage.
 * @export
 * @interface EsimUsageResponse
 */
export interface EsimUsageResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof EsimUsageResponse
     */
    status?: string;
    /**
     * 
     * @type {EsimUsage}
     * @memberof EsimUsageResponse
     */
    data?: EsimUsage;
}
/**
 * 
 * @export
 * @interface EsimsByReferenceData
 */
export interface EsimsByReferenceData {
    /**
     * 
     * @type {Array<Esim>}
     * @memberof EsimsByReferenceData
     */
    esims?: Array<Esim>;
}
/**
 * eSIMs of your account.
 * @export
 * @interface EsimsResponse
 */
export interface EsimsResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof EsimsResponse
     */
    status?: string;
    /**
     * An array of eSIMs; an object `{esims: [...]}` when you sent `referenceId`. Returned as plain JSON.
     * @type {any}
     * @memberof EsimsResponse
     */
    data?: any | null;
}
/**
 * 
 * @export
 * @interface ExchangeRate
 */
export interface ExchangeRate {
    /**
     * Source currency code.
     * @type {string}
     * @memberof ExchangeRate
     */
    source?: string | null;
    /**
     * Target currency code.
     * @type {string}
     * @memberof ExchangeRate
     */
    target?: string | null;
    /**
     * How many units of `target` one unit of `source` buys.
     * @type {number}
     * @memberof ExchangeRate
     */
    rate?: number | null;
    /**
     * The time the rate applies to, for example `2023-01-01T00:00:00+0000`.
     * @type {string}
     * @memberof ExchangeRate
     */
    datetime?: string | null;
}
/**
 * Exchange rates.
 * @export
 * @interface ExchangeRatesResponse
 */
export interface ExchangeRatesResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof ExchangeRatesResponse
     */
    status?: string;
    /**
     * 
     * @type {Array<ExchangeRate>}
     * @memberof ExchangeRatesResponse
     */
    data?: Array<ExchangeRate>;
}
/**
 * 
 * @export
 * @interface HealthResponse
 */
export interface HealthResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof HealthResponse
     */
    status?: string;
    /**
     * Server time, ISO 8601.
     * @type {string}
     * @memberof HealthResponse
     */
    data?: string;
}
/**
 * 
 * @export
 * @interface InstantEsimOrder
 */
export interface InstantEsimOrder {
    /**
     * The ID of the order.
     * @type {string}
     * @memberof InstantEsimOrder
     */
    id?: string | null;
    /**
     * Your reference ID for the order.
     * @type {string}
     * @memberof InstantEsimOrder
     */
    referenceId?: string;
    /**
     * 
     * @type {string}
     * @memberof InstantEsimOrder
     */
    orderType?: string | null;
    /**
     * Order status: `PENDING`, `COMPLETED`, `ARCHIVED`, `CANCELLED`, `REFUNDED` or `REQUIRE_ACTION`.
     * @type {string}
     * @memberof InstantEsimOrder
     */
    status?: string | null;
    /**
     * 
     * @type {number}
     * @memberof InstantEsimOrder
     */
    total?: number | null;
    /**
     * 
     * @type {string}
     * @memberof InstantEsimOrder
     */
    currency?: string;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof InstantEsimOrder
     */
    createdAt?: number | null;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof InstantEsimOrder
     */
    updatedAt?: number | null;
    /**
     * The fulfilled eSIMs, ready to use.
     * @type {Array<Esim>}
     * @memberof InstantEsimOrder
     */
    esims?: Array<Esim>;
}
/**
 * Error body of the instant order. `recovery` is set when the order was created but not applied (package needs `startDate`): finish with `POST /api/esim/apply`.
 * @export
 * @interface InstantEsimOrderError
 */
export interface InstantEsimOrderError {
    /**
     * Human-readable error message.
     * @type {string}
     * @memberof InstantEsimOrderError
     */
    message?: string;
    /**
     * `failed`.
     * @type {string}
     * @memberof InstantEsimOrderError
     */
    status?: string;
    /**
     * Machine-readable error code, when the endpoint sends one.
     * @type {string}
     * @memberof InstantEsimOrderError
     */
    code?: string;
    /**
     * Validation or unexpected-error message (validation text such as `"packageId" is required`).
     * @type {string}
     * @memberof InstantEsimOrderError
     */
    error?: string;
    /**
     * 
     * @type {EsimOrderRecovery}
     * @memberof InstantEsimOrderError
     */
    recovery?: EsimOrderRecovery;
}
/**
 * An instant eSIM order with its generated eSIMs.
 * @export
 * @interface InstantEsimOrderResponse
 */
export interface InstantEsimOrderResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof InstantEsimOrderResponse
     */
    status?: string;
    /**
     * 
     * @type {InstantEsimOrder}
     * @memberof InstantEsimOrderResponse
     */
    data?: InstantEsimOrder;
}
/**
 * 
 * @export
 * @interface InsuranceCountriesData
 */
export interface InsuranceCountriesData {
    /**
     * 
     * @type {Array<InsuranceCountry>}
     * @memberof InsuranceCountriesData
     */
    countries?: Array<InsuranceCountry>;
}
/**
 * Countries with insurance products.
 * @export
 * @interface InsuranceCountriesResponse
 */
export interface InsuranceCountriesResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof InsuranceCountriesResponse
     */
    status?: string;
    /**
     * 
     * @type {InsuranceCountriesData}
     * @memberof InsuranceCountriesResponse
     */
    data?: InsuranceCountriesData;
}
/**
 * 
 * @export
 * @interface InsuranceCountry
 */
export interface InsuranceCountry {
    /**
     * The ISO country code. Use this as `countryCode` on `/api/insurance/packages`.
     * @type {string}
     * @memberof InsuranceCountry
     */
    code?: string;
    /**
     * The full country name. Use this as `country` on `/api/insurance/packages`.
     * @type {string}
     * @memberof InsuranceCountry
     */
    name?: string;
    /**
     * The URL-friendly form of the country name.
     * @type {string}
     * @memberof InsuranceCountry
     */
    slug?: string;
    /**
     * `local`, `regional` or `global`.
     * @type {string}
     * @memberof InsuranceCountry
     */
    geography?: string;
}
/**
 * The primary insured traveller. A conditional field the package does not ask for is ignored.
 * @export
 * @interface InsuranceInsurer
 */
export interface InsuranceInsurer {
    /**
     * The traveller's first name.
     * @type {string}
     * @memberof InsuranceInsurer
     */
    firstName: string;
    /**
     * The traveller's last name.
     * @type {string}
     * @memberof InsuranceInsurer
     */
    lastName: string;
    /**
     * The traveller's nationality.
     * @type {string}
     * @memberof InsuranceInsurer
     */
    nationality: string;
    /**
     * The traveller's date of birth in `DD/MM/YYYY` format. Must be in the past, and no more than 120 years ago. Required when the package's `requirements.dateOfBirth` is `true`.
     * @type {string}
     * @memberof InsuranceInsurer
     */
    dateOfBirth?: string;
    /**
     * The traveller's identification number, 5 to 20 alphanumeric characters. Required when `requirements.idNumber` is `true`.
     * @type {string}
     * @memberof InsuranceInsurer
     */
    idNumber?: string;
    /**
     * The traveller's passport number, 5 to 20 alphanumeric characters. Required when `requirements.passportNumber` is `true`.
     * @type {string}
     * @memberof InsuranceInsurer
     */
    passportNumber?: string;
}
/**
 * 
 * @export
 * @interface InsuranceOrder
 */
export interface InsuranceOrder {
    /**
     * The ID of the insurance order.
     * @type {string}
     * @memberof InsuranceOrder
     */
    id?: string | null;
    /**
     * The reference ID you provided, or an empty string.
     * @type {string}
     * @memberof InsuranceOrder
     */
    referenceId?: string;
    /**
     * How the order was placed. Always `api` for orders created through `POST /api/insurance/order`.
     * @type {string}
     * @memberof InsuranceOrder
     */
    orderType?: string | null;
    /**
     * The status of the order.
     * @type {string}
     * @memberof InsuranceOrder
     */
    status?: string | null;
    /**
     * The total charged for the order.
     * @type {number}
     * @memberof InsuranceOrder
     */
    total?: number | null;
    /**
     * The currency of `total`.
     * @type {string}
     * @memberof InsuranceOrder
     */
    currency?: string | null;
    /**
     * The Unix timestamp of when the order was created.
     * @type {number}
     * @memberof InsuranceOrder
     */
    createdAt?: number | null;
    /**
     * The Unix timestamp of when the order was last updated.
     * @type {number}
     * @memberof InsuranceOrder
     */
    updatedAt?: number | null;
    /**
     * One entry per reserved policy. A `quantity` of `2` produces two entries sharing the same `packageId`, each with a distinct `policyId`.
     * @type {Array<InsuranceOrderItem>}
     * @memberof InsuranceOrder
     */
    items?: Array<InsuranceOrderItem>;
}
/**
 * 
 * @export
 * @interface InsuranceOrderItem
 */
export interface InsuranceOrderItem {
    /**
     * The ID of the reserved policy. Pass this to `POST /api/insurance/apply`.
     * @type {string}
     * @memberof InsuranceOrderItem
     */
    policyId?: string | null;
    /**
     * The ID of the insurance package that was ordered.
     * @type {string}
     * @memberof InsuranceOrderItem
     */
    packageId?: string | null;
    /**
     * The display name of the package.
     * @type {string}
     * @memberof InsuranceOrderItem
     */
    _package?: string;
    /**
     * The service type. Always `insurance`.
     * @type {string}
     * @memberof InsuranceOrderItem
     */
    type?: string;
    /**
     * The price of the package.
     * @type {number}
     * @memberof InsuranceOrderItem
     */
    price?: number;
    /**
     * The currency of `price`.
     * @type {string}
     * @memberof InsuranceOrderItem
     */
    currency?: string;
    /**
     * The Unix timestamp of when the order was created.
     * @type {number}
     * @memberof InsuranceOrderItem
     */
    createdAt?: number | null;
    /**
     * The Unix timestamp of when the order was last updated.
     * @type {number}
     * @memberof InsuranceOrderItem
     */
    updatedAt?: number | null;
}
/**
 * An insurance order.
 * @export
 * @interface InsuranceOrderResponse
 */
export interface InsuranceOrderResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof InsuranceOrderResponse
     */
    status?: string;
    /**
     * 
     * @type {InsuranceOrder}
     * @memberof InsuranceOrderResponse
     */
    data?: InsuranceOrder;
}
/**
 * 
 * @export
 * @interface InsuranceOrdersData
 */
export interface InsuranceOrdersData {
    /**
     * 
     * @type {Array<InsuranceOrder>}
     * @memberof InsuranceOrdersData
     */
    orders?: Array<InsuranceOrder>;
}
/**
 * Your insurance orders, newest first.
 * @export
 * @interface InsuranceOrdersResponse
 */
export interface InsuranceOrdersResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof InsuranceOrdersResponse
     */
    status?: string;
    /**
     * 
     * @type {InsuranceOrdersData}
     * @memberof InsuranceOrdersResponse
     */
    data?: InsuranceOrdersData;
}
/**
 * 
 * @export
 * @interface InsurancePackage
 */
export interface InsurancePackage {
    /**
     * The ID you pass to `POST /api/insurance/order`. Always starts with `insurance-`.
     * @type {string}
     * @memberof InsurancePackage
     */
    packageId?: string | null;
    /**
     * The display name of the package.
     * @type {string}
     * @memberof InsurancePackage
     */
    _package?: string | null;
    /**
     * The insurance provider that underwrites the policy.
     * @type {string}
     * @memberof InsurancePackage
     */
    provider?: string | null;
    /**
     * The package type.
     * @type {string}
     * @memberof InsurancePackage
     */
    type?: string | null;
    /**
     * The charge amount for the package, expressed in `currency`.
     * @type {number}
     * @memberof InsurancePackage
     */
    charge?: number | null;
    /**
     * The number of days of coverage the package allows.
     * @type {number}
     * @memberof InsurancePackage
     */
    day?: number | null;
    /**
     * The price of the package, expressed in `currency`.
     * @type {number}
     * @memberof InsurancePackage
     */
    price?: number | null;
    /**
     * The currency of `price` and `charge`. Always `USD`.
     * @type {string}
     * @memberof InsurancePackage
     */
    currency?: string;
    /**
     * 
     * @type {InsuranceRequirements}
     * @memberof InsurancePackage
     */
    requirements?: InsuranceRequirements;
    /**
     * 
     * @type {Array<string>}
     * @memberof InsurancePackage
     */
    notes?: Array<string>;
}
/**
 * The product that holds the package, with only that package in `packages`.
 * @export
 * @interface InsurancePackageResponse
 */
export interface InsurancePackageResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof InsurancePackageResponse
     */
    status?: string;
    /**
     * 
     * @type {InsuranceProduct}
     * @memberof InsurancePackageResponse
     */
    data?: InsuranceProduct;
}
/**
 * 
 * @export
 * @interface InsurancePackagesData
 */
export interface InsurancePackagesData {
    /**
     * 
     * @type {Array<InsuranceProduct>}
     * @memberof InsurancePackagesData
     */
    packages?: Array<InsuranceProduct>;
}
/**
 * Insurance products with their packages.
 * @export
 * @interface InsurancePackagesResponse
 */
export interface InsurancePackagesResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof InsurancePackagesResponse
     */
    status?: string;
    /**
     * 
     * @type {InsurancePackagesData}
     * @memberof InsurancePackagesResponse
     */
    data?: InsurancePackagesData;
}
/**
 * 
 * @export
 * @interface InsurancePoliciesData
 */
export interface InsurancePoliciesData {
    /**
     * 
     * @type {Array<InsurancePolicy>}
     * @memberof InsurancePoliciesData
     */
    policies?: Array<InsurancePolicy>;
}
/**
 * Your policies, newest first.
 * @export
 * @interface InsurancePoliciesResponse
 */
export interface InsurancePoliciesResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof InsurancePoliciesResponse
     */
    status?: string;
    /**
     * 
     * @type {InsurancePoliciesData}
     * @memberof InsurancePoliciesResponse
     */
    data?: InsurancePoliciesData;
}
/**
 * Policy responses never echo back traveller PII. Only `insurerName` and the issued policy document are exposed.
 * @export
 * @interface InsurancePolicy
 */
export interface InsurancePolicy {
    /**
     * The ID of the policy.
     * @type {string}
     * @memberof InsurancePolicy
     */
    policyId?: string;
    /**
     * The ID of the order the policy was reserved through.
     * @type {string}
     * @memberof InsurancePolicy
     */
    orderId?: string;
    /**
     * The ID of the insurance package.
     * @type {string}
     * @memberof InsurancePolicy
     */
    packageId?: string;
    /**
     * The display name of the package.
     * @type {string}
     * @memberof InsurancePolicy
     */
    _package?: string;
    /**
     * The country the policy is associated with.
     * @type {string}
     * @memberof InsurancePolicy
     */
    countryName?: string;
    /**
     * The service type. Always `insurance`.
     * @type {string}
     * @memberof InsurancePolicy
     */
    type?: string;
    /**
     * Policy status: `NEW`, `PENDING`, `ISSUED`, `ACTIVE`, `EXPIRED`, `CANCELLED`, `REQUIRE_ACTION` or `UNKNOWN`.
     * @type {string}
     * @memberof InsurancePolicy
     */
    status?: string;
    /**
     * The coverage start date, `DD/MM/YYYY`.
     * @type {string}
     * @memberof InsurancePolicy
     */
    startDate?: string;
    /**
     * The coverage end date, `DD/MM/YYYY`.
     * @type {string}
     * @memberof InsurancePolicy
     */
    endDate?: string;
    /**
     * The insured traveller's full name.
     * @type {string}
     * @memberof InsurancePolicy
     */
    insurerName?: string;
    /**
     * 
     * @type {InsuranceRequirements}
     * @memberof InsurancePolicy
     */
    requirements?: InsuranceRequirements;
    /**
     * 
     * @type {InsurancePolicyCoverage}
     * @memberof InsurancePolicy
     */
    coverage?: InsurancePolicyCoverage;
    /**
     * 
     * @type {InsurancePolicyDocument}
     * @memberof InsurancePolicy
     */
    policy?: InsurancePolicyDocument | null;
    /**
     * The Unix timestamp of when the policy was reserved.
     * @type {number}
     * @memberof InsurancePolicy
     */
    createdAt?: number;
    /**
     * The Unix timestamp of when the policy was last updated.
     * @type {number}
     * @memberof InsurancePolicy
     */
    updatedAt?: number;
    /**
     * The Unix timestamp of when coverage expires, or `-1` if not applicable. `-1` when not set.
     * @type {number}
     * @memberof InsurancePolicy
     */
    expiredAt?: number;
}
/**
 * The coverage summary, containing `insuredType`, `day`, and `benefits`.
 * @export
 * @interface InsurancePolicyCoverage
 */
export interface InsurancePolicyCoverage {
    /**
     * 
     * @type {string}
     * @memberof InsurancePolicyCoverage
     */
    insuredType?: string;
    /**
     * 
     * @type {number}
     * @memberof InsurancePolicyCoverage
     */
    day?: number;
    /**
     * 
     * @type {Array<string>}
     * @memberof InsurancePolicyCoverage
     */
    benefits?: Array<string>;
}
/**
 * The issued policy document, or `null` if the policy has not been issued yet.
 * @export
 * @interface InsurancePolicyDocument
 */
export interface InsurancePolicyDocument {
    /**
     * The provider's policy number.
     * @type {string}
     * @memberof InsurancePolicyDocument
     */
    policyNo?: string;
    /**
     * The date the provider issued the policy.
     * @type {string}
     * @memberof InsurancePolicyDocument
     */
    policyIssuanceDate?: string;
    /**
     * A link to the policy document. Pass this to your customer.
     * @type {string}
     * @memberof InsurancePolicyDocument
     */
    policyLink?: string;
}
/**
 * An insurance policy.
 * @export
 * @interface InsurancePolicyResponse
 */
export interface InsurancePolicyResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof InsurancePolicyResponse
     */
    status?: string;
    /**
     * 
     * @type {InsurancePolicy}
     * @memberof InsurancePolicyResponse
     */
    data?: InsurancePolicy;
}
/**
 * 
 * @export
 * @interface InsuranceProduct
 */
export interface InsuranceProduct {
    /**
     * The ID of the insurance product.
     * @type {string}
     * @memberof InsuranceProduct
     */
    id?: string | null;
    /**
     * The display name of the product.
     * @type {string}
     * @memberof InsuranceProduct
     */
    name?: string | null;
    /**
     * The URL-friendly form of the product name.
     * @type {string}
     * @memberof InsuranceProduct
     */
    slug?: string | null;
    /**
     * The full name of the country the product is associated with.
     * @type {string}
     * @memberof InsuranceProduct
     */
    countryName?: string | null;
    /**
     * The ISO code of the country the product is associated with.
     * @type {string}
     * @memberof InsuranceProduct
     */
    countryCode?: string | null;
    /**
     * The URL-friendly form of the country name.
     * @type {string}
     * @memberof InsuranceProduct
     */
    countrySlug?: string | null;
    /**
     * `local`, `regional` or `global`.
     * @type {string}
     * @memberof InsuranceProduct
     */
    geography?: string | null;
    /**
     * The region the country belongs to.
     * @type {string}
     * @memberof InsuranceProduct
     */
    region?: string | null;
    /**
     * A description of the product.
     * @type {string}
     * @memberof InsuranceProduct
     */
    description?: string | null;
    /**
     * The image URL for the product.
     * @type {string}
     * @memberof InsuranceProduct
     */
    image?: string | null;
    /**
     * The coverage areas included in the product. Provider-defined, treat as opaque display content.
     * @type {Array<string>}
     * @memberof InsuranceProduct
     */
    coverages?: Array<string>;
    /**
     * The type of traveller the product insures.
     * @type {string}
     * @memberof InsuranceProduct
     */
    insuredType?: string | null;
    /**
     * The nationalities eligible for this product.
     * @type {Array<string>}
     * @memberof InsuranceProduct
     */
    eligibleNationality?: Array<string>;
    /**
     * The ISO codes of the eligible nationalities.
     * @type {Array<string>}
     * @memberof InsuranceProduct
     */
    eligibleNationCodes?: Array<string>;
    /**
     * The benefits included in the product. Provider-defined, treat as opaque display content.
     * @type {Array<string>}
     * @memberof InsuranceProduct
     */
    benefits?: Array<string>;
    /**
     * The lowest package price for this product.
     * @type {number}
     * @memberof InsuranceProduct
     */
    minPrice?: number | null;
    /**
     * The highest package price for this product.
     * @type {number}
     * @memberof InsuranceProduct
     */
    maxPrice?: number | null;
    /**
     * The purchasable packages for this product.
     * @type {Array<InsurancePackage>}
     * @memberof InsuranceProduct
     */
    packages?: Array<InsurancePackage>;
}
/**
 * The traveller fields you must supply when issuing a policy for this package. Snapshotted onto every policy created from the package. `mobile` and `email` are required on every apply call regardless.
 * @export
 * @interface InsuranceRequirements
 */
export interface InsuranceRequirements {
    /**
     * When `true`, `mobile` must be supplied.
     * @type {boolean}
     * @memberof InsuranceRequirements
     */
    phoneNumber?: boolean;
    /**
     * When `true`, `insurer.dateOfBirth` must be supplied.
     * @type {boolean}
     * @memberof InsuranceRequirements
     */
    dateOfBirth?: boolean;
    /**
     * When `true`, `insurer.idNumber` must be supplied.
     * @type {boolean}
     * @memberof InsuranceRequirements
     */
    idNumber?: boolean;
    /**
     * When `true`, `insurer.passportNumber` must be supplied.
     * @type {boolean}
     * @memberof InsuranceRequirements
     */
    passportNumber?: boolean;
}
/**
 * 
 * @export
 * @interface OrderItem
 */
export interface OrderItem {
    /**
     * The ID of the eSIM. Use it with `POST /api/esim/apply`.
     * @type {string}
     * @memberof OrderItem
     */
    esimId?: string | null;
    /**
     * 
     * @type {string}
     * @memberof OrderItem
     */
    packageId?: string | null;
    /**
     * 
     * @type {string}
     * @memberof OrderItem
     */
    _package?: string | null;
    /**
     * The item type. Always `esim` (top-up items too).
     * @type {string}
     * @memberof OrderItem
     */
    type?: string;
    /**
     * 
     * @type {number}
     * @memberof OrderItem
     */
    price?: number | null;
    /**
     * 
     * @type {string}
     * @memberof OrderItem
     */
    currency?: string;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof OrderItem
     */
    createdAt?: number | null;
    /**
     * Unix timestamp (seconds since epoch).
     * @type {number}
     * @memberof OrderItem
     */
    updatedAt?: number | null;
}
/**
 * 
 * @export
 * @interface OrderItemInput
 */
export interface OrderItemInput {
    /**
     * The `packageId` from `GET /api/esim/packages`.
     * @type {string}
     * @memberof OrderItemInput
     */
    packageId: string;
    /**
     * How many eSIMs of this package to buy. At least 1; the total across all items cannot exceed 5.
     * @type {number}
     * @memberof OrderItemInput
     */
    quantity: number;
}
/**
 * What the package needs when you generate the eSIM profile.
 * @export
 * @interface PackageRequirements
 */
export interface PackageRequirements {
    /**
     * `true` means `POST /api/esim/apply` needs a `startDate` (`YYYY-MM-DD`).
     * @type {boolean}
     * @memberof PackageRequirements
     */
    travelDate?: boolean;
}
/**
 * Pagination information returned by `GET /api/esim/packages`.
 * @export
 * @interface Pagination
 */
export interface Pagination {
    /**
     * 
     * @type {number}
     * @memberof Pagination
     */
    page?: number;
    /**
     * 
     * @type {number}
     * @memberof Pagination
     */
    pageSize?: number;
    /**
     * 
     * @type {number}
     * @memberof Pagination
     */
    totalItems?: number;
    /**
     * 
     * @type {number}
     * @memberof Pagination
     */
    totalPages?: number;
    /**
     * 
     * @type {boolean}
     * @memberof Pagination
     */
    hasNextPage?: boolean;
    /**
     * 
     * @type {boolean}
     * @memberof Pagination
     */
    hasPreviousPage?: boolean;
}
/**
 * Sent when your partner account balance changes.
 * @export
 * @interface PartnerBalanceEvent
 */
export interface PartnerBalanceEvent {
    /**
     * For partner events, this is `partner`.
     * @type {string}
     * @memberof PartnerBalanceEvent
     */
    eventCategory?: PartnerBalanceEventEventCategoryEnum;
    /**
     * `low_balance`: your balance fell below the configured threshold. `insufficient_balance`: a transaction was attempted that exceeds your current balance. `top_up`: funds were added to your partner account.
     * @type {string}
     * @memberof PartnerBalanceEvent
     */
    eventType?: PartnerBalanceEventEventTypeEnum;
    /**
     * 
     * @type {PartnerBalanceEventData}
     * @memberof PartnerBalanceEvent
     */
    data?: PartnerBalanceEventData;
}


/**
 * @export
 */
export const PartnerBalanceEventEventCategoryEnum = {
    Partner: 'partner'
} as const;
export type PartnerBalanceEventEventCategoryEnum = typeof PartnerBalanceEventEventCategoryEnum[keyof typeof PartnerBalanceEventEventCategoryEnum];

/**
 * @export
 */
export const PartnerBalanceEventEventTypeEnum = {
    LowBalance: 'low_balance',
    InsufficientBalance: 'insufficient_balance',
    TopUp: 'top_up'
} as const;
export type PartnerBalanceEventEventTypeEnum = typeof PartnerBalanceEventEventTypeEnum[keyof typeof PartnerBalanceEventEventTypeEnum];

/**
 * 
 * @export
 * @interface PartnerBalanceEventData
 */
export interface PartnerBalanceEventData {
    /**
     * The time when the event was triggered, in unix timestamp format (seconds since epoch).
     * @type {number}
     * @memberof PartnerBalanceEventData
     */
    timestamp?: number;
    /**
     * The currency balance amount.
     * @type {number}
     * @memberof PartnerBalanceEventData
     */
    balance?: number;
    /**
     * The threshold amount that triggered the event, if applicable.
     * @type {number}
     * @memberof PartnerBalanceEventData
     */
    threshold?: number;
    /**
     * The percentage of the threshold relative to the total balance, if applicable.
     * @type {number}
     * @memberof PartnerBalanceEventData
     */
    thresholdPercentage?: number;
    /**
     * The currency of the balance, in ISO 4217 format (e.g., USD, EUR).
     * @type {string}
     * @memberof PartnerBalanceEventData
     */
    currency?: string;
}
/**
 * Error body of every refund endpoint, authentication and validation failures included: `{message, status, code}`, plus `reasons` (for `REFUND_NOT_ELIGIBLE`) and `refundId` (for `REFUND_REQUEST_ALREADY_EXISTS`). An unexpected server error can still answer `{error}`.
 * @export
 * @interface RefundError
 */
export interface RefundError {
    /**
     * 
     * @type {string}
     * @memberof RefundError
     */
    message?: string;
    /**
     * 
     * @type {string}
     * @memberof RefundError
     */
    status?: string;
    /**
     * Error code; branch on it. Known values: `INVALID_PARAMETER`, `REFUND_INVALID_REASON`, `REFUND_NOTES_REQUIRED`, `ESIM_NOT_FOUND`, `REFUND_REQUEST_NOT_FOUND`, `REFUND_REQUEST_ALREADY_EXISTS`, `REFUND_INVALID_STATUS`, `REFUND_NOT_ELIGIBLE`, `REFUND_PRODUCT_TYPE_NOT_SUPPORTED`, `REFUND_CREATE_FAILED`, `REFUND_GET_FAILED`, `REFUND_CANCEL_FAILED`, `REFUND_SERVICE_NOT_CONFIGURED`, `UNAUTHORIZED`, `API_KEY_NOT_FOUND`, `API_KEY_FORBIDDEN`, `API_KEY_USAGE_EXCEEDED`. Other upstream codes the API knows can also pass through, so treat unknown values as errors of the HTTP status.
     * @type {string}
     * @memberof RefundError
     */
    code?: string;
    /**
     * The already-open request. Only with `REFUND_REQUEST_ALREADY_EXISTS`.
     * @type {string}
     * @memberof RefundError
     */
    refundId?: string;
    /**
     * Why the eSIM cannot be refunded. Only with `REFUND_NOT_ELIGIBLE`.
     * @type {Array<RefundIssue>}
     * @memberof RefundError
     */
    reasons?: Array<RefundIssue>;
    /**
     * Only on an unexpected server error.
     * @type {string}
     * @memberof RefundError
     */
    error?: string;
}
/**
 * Sent when Roamify support has decided one of your refund requests. No event is sent when a request is created, approved for processing or cancelled.
 * @export
 * @interface RefundEvent
 */
export interface RefundEvent {
    /**
     * A stable identifier of this event, in the form `rfd_{refund_id}_{event_type}`. It is the same every time the same event is delivered; use it to drop duplicates.
     * @type {string}
     * @memberof RefundEvent
     */
    eventId?: string;
    /**
     * For refund events, this is `refund`.
     * @type {string}
     * @memberof RefundEvent
     */
    eventCategory?: RefundEventEventCategoryEnum;
    /**
     * `refunded`: the request was approved and the refund is complete. `rejected`: the request was rejected.
     * @type {string}
     * @memberof RefundEvent
     */
    eventType?: RefundEventEventTypeEnum;
    /**
     * 
     * @type {RefundEventData}
     * @memberof RefundEvent
     */
    data?: RefundEventData;
}


/**
 * @export
 */
export const RefundEventEventCategoryEnum = {
    Refund: 'refund'
} as const;
export type RefundEventEventCategoryEnum = typeof RefundEventEventCategoryEnum[keyof typeof RefundEventEventCategoryEnum];

/**
 * @export
 */
export const RefundEventEventTypeEnum = {
    Refunded: 'refunded',
    Rejected: 'rejected'
} as const;
export type RefundEventEventTypeEnum = typeof RefundEventEventTypeEnum[keyof typeof RefundEventEventTypeEnum];

/**
 * 
 * @export
 * @interface RefundEventData
 */
export interface RefundEventData {
    /**
     * The time when the event was sent, in unix timestamp format (seconds since epoch).
     * @type {number}
     * @memberof RefundEventData
     */
    timestamp?: number;
    /**
     * The ID of the refund request.
     * @type {string}
     * @memberof RefundEventData
     */
    refundId?: string;
    /**
     * The status of the request.
     * @type {string}
     * @memberof RefundEventData
     */
    status?: RefundEventDataStatusEnum;
    /**
     * The refunded product. Always `esim` for now.
     * @type {string}
     * @memberof RefundEventData
     */
    productType?: string;
    /**
     * The unique identifier of the eSIM.
     * @type {string}
     * @memberof RefundEventData
     */
    esimId?: string;
    /**
     * The ICCID of the eSIM, or an empty string if the eSIM was never redeemed.
     * @type {string}
     * @memberof RefundEventData
     */
    iccid?: string;
    /**
     * The `referenceId` of the order, or an empty string.
     * @type {string}
     * @memberof RefundEventData
     */
    referenceId?: string;
    /**
     * The ID of the order the eSIM belongs to.
     * @type {string}
     * @memberof RefundEventData
     */
    orderId?: string;
    /**
     * 
     * @type {RefundReason}
     * @memberof RefundEventData
     */
    reason?: RefundReason;
    /**
     * The amount refunded, in `currency`. `null` for `rejected`.
     * @type {number}
     * @memberof RefundEventData
     */
    amount?: number | null;
    /**
     * The currency of `amount`. `null` for `rejected`.
     * @type {string}
     * @memberof RefundEventData
     */
    currency?: string | null;
    /**
     * The amount credited to your balance in USD, when the order was paid with your balance. Otherwise `null`.
     * @type {number}
     * @memberof RefundEventData
     */
    balanceCreditUsd?: number | null;
    /**
     * The ID of the refund of the payment. `null` for `rejected`.
     * @type {string}
     * @memberof RefundEventData
     */
    transactionId?: string | null;
    /**
     * How the order was paid, in lowercase. `null` for `rejected`.
     * @type {string}
     * @memberof RefundEventData
     */
    paymentMethod?: string | null;
    /**
     * Why support rejected the request, for `rejected` only. Otherwise `null`.
     * @type {string}
     * @memberof RefundEventData
     */
    rejectionReason?: string | null;
    /**
     * Support's explanation, for `rejected` only, when given. Otherwise `null`.
     * @type {string}
     * @memberof RefundEventData
     */
    rejectionNote?: string | null;
    /**
     * When the request was created, in unix timestamp format.
     * @type {number}
     * @memberof RefundEventData
     */
    requestedAt?: number;
    /**
     * When the request was decided, in unix timestamp format, or `null`.
     * @type {number}
     * @memberof RefundEventData
     */
    processedAt?: number | null;
}


/**
 * @export
 */
export const RefundEventDataStatusEnum = {
    Refunded: 'REFUNDED',
    Rejected: 'REJECTED'
} as const;
export type RefundEventDataStatusEnum = typeof RefundEventDataStatusEnum[keyof typeof RefundEventDataStatusEnum];

/**
 * 
 * @export
 * @interface RefundHistoryEntry
 */
export interface RefundHistoryEntry {
    /**
     * 
     * @type {string}
     * @memberof RefundHistoryEntry
     */
    status?: string;
    /**
     * Unix seconds.
     * @type {number}
     * @memberof RefundHistoryEntry
     */
    at?: number;
}
/**
 * Why an eSIM cannot be refunded (`REFUND_NOT_ELIGIBLE`).
 * @export
 * @interface RefundIssue
 */
export interface RefundIssue {
    /**
     * For example `ESIM_ALREADY_REFUNDED`.
     * @type {string}
     * @memberof RefundIssue
     */
    code?: string;
    /**
     * 
     * @type {string}
     * @memberof RefundIssue
     */
    message?: string;
}
/**
 * What was refunded. `esimId` and `orderId` are always set; the other keys only when they have a value.
 * @export
 * @interface RefundItem
 */
export interface RefundItem {
    /**
     * 
     * @type {string}
     * @memberof RefundItem
     */
    esimId?: string;
    /**
     * 
     * @type {string}
     * @memberof RefundItem
     */
    orderId?: string;
    /**
     * Only once the eSIM was redeemed.
     * @type {string}
     * @memberof RefundItem
     */
    iccid?: string;
    /**
     * When known.
     * @type {string}
     * @memberof RefundItem
     */
    referenceId?: string;
    /**
     * When known.
     * @type {string}
     * @memberof RefundItem
     */
    countryName?: string;
    /**
     * When known.
     * @type {string}
     * @memberof RefundItem
     */
    optionName?: string;
}

/**
 * Why you are asking for the refund. `UNABLE_TO_INSTALL`: the eSIM could not be installed or activated on the device. `NO_CONNECTIVITY`: installed but no data connection at the destination. `WRONG_PACKAGE`: the wrong destination or data plan was purchased. `DUPLICATE_PURCHASE`: purchased more than once by mistake. `TRIP_CANCELLED`: the trip was cancelled or changed. `DEVICE_NOT_COMPATIBLE`: the device does not support eSIM or is locked. `CUSTOMER_REQUEST`: the customer changed their mind. `OTHER`: anything else; `notes` of at least 10 characters are required.
 * @export
 */
export const RefundReason = {
    UnableToInstall: 'UNABLE_TO_INSTALL',
    NoConnectivity: 'NO_CONNECTIVITY',
    WrongPackage: 'WRONG_PACKAGE',
    DuplicatePurchase: 'DUPLICATE_PURCHASE',
    TripCancelled: 'TRIP_CANCELLED',
    DeviceNotCompatible: 'DEVICE_NOT_COMPATIBLE',
    CustomerRequest: 'CUSTOMER_REQUEST',
    Other: 'OTHER'
} as const;
export type RefundReason = typeof RefundReason[keyof typeof RefundReason];

/**
 * A request asking Roamify support to refund one eSIM of one of your orders. The refund happens only after support approves it.
 * @export
 * @interface RefundRequest
 */
export interface RefundRequest {
    /**
     * The ID of the request.
     * @type {string}
     * @memberof RefundRequest
     */
    refundId?: string;
    /**
     * `PENDING`, `PROCESSING`, `REFUNDED`, `REJECTED` or `CANCELLED`.
     * @type {string}
     * @memberof RefundRequest
     */
    status?: string;
    /**
     * Always `esim` for now.
     * @type {string}
     * @memberof RefundRequest
     */
    productType?: string;
    /**
     * 
     * @type {RefundItem}
     * @memberof RefundRequest
     */
    item?: RefundItem;
    /**
     * The reason you sent. See `RefundReason`.
     * @type {string}
     * @memberof RefundRequest
     */
    reason?: string;
    /**
     * Your notes.
     * @type {string}
     * @memberof RefundRequest
     */
    notes?: string;
    /**
     * The amount refunded, in `currency`. `null` until the request is `REFUNDED`.
     * @type {number}
     * @memberof RefundRequest
     */
    amount?: number | null;
    /**
     * The currency of `amount`.
     * @type {string}
     * @memberof RefundRequest
     */
    currency?: string | null;
    /**
     * The amount credited to your balance in USD, for orders paid with your balance.
     * @type {number}
     * @memberof RefundRequest
     */
    balanceCreditUsd?: number | null;
    /**
     * 
     * @type {RefundTransaction}
     * @memberof RefundRequest
     */
    transaction?: RefundTransaction | null;
    /**
     * Why support rejected it: `DATA_USED`, `ESIM_ACTIVATED`, `OUTSIDE_REFUND_WINDOW`, `ESIM_EXPIRED`, `NETWORK_CONDITIONS_ONLY`, `INSUFFICIENT_INFORMATION`, `DUPLICATE_REQUEST` or `OTHER`; null unless rejected.
     * @type {string}
     * @memberof RefundRequest
     */
    rejectionReason?: string | null;
    /**
     * Support's explanation, when given.
     * @type {string}
     * @memberof RefundRequest
     */
    rejectionNote?: string | null;
    /**
     * Unix timestamp in seconds.
     * @type {number}
     * @memberof RefundRequest
     */
    createdAt?: number | null;
    /**
     * Unix timestamp in seconds.
     * @type {number}
     * @memberof RefundRequest
     */
    updatedAt?: number | null;
    /**
     * Unix timestamp in seconds.
     * @type {number}
     * @memberof RefundRequest
     */
    processedAt?: number | null;
    /**
     * Unix timestamp in seconds.
     * @type {number}
     * @memberof RefundRequest
     */
    cancelledAt?: number | null;
    /**
     * Status changes, oldest first.
     * @type {Array<RefundHistoryEntry>}
     * @memberof RefundRequest
     */
    history?: Array<RefundHistoryEntry>;
}
/**
 * 
 * @export
 * @interface RefundRequestList
 */
export interface RefundRequestList {
    /**
     * 
     * @type {Array<RefundRequest>}
     * @memberof RefundRequestList
     */
    items?: Array<RefundRequest>;
    /**
     * Send it back as `cursor` to get the next page. `null` on the last page.
     * @type {string}
     * @memberof RefundRequestList
     */
    nextCursor?: string | null;
}
/**
 * One refund request.
 * @export
 * @interface RefundRequestResponse
 */
export interface RefundRequestResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof RefundRequestResponse
     */
    status?: string;
    /**
     * 
     * @type {RefundRequest}
     * @memberof RefundRequestResponse
     */
    data?: RefundRequest;
}
/**
 * A page of refund requests, newest first.
 * @export
 * @interface RefundRequestsResponse
 */
export interface RefundRequestsResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof RefundRequestsResponse
     */
    status?: string;
    /**
     * 
     * @type {RefundRequestList}
     * @memberof RefundRequestsResponse
     */
    data?: RefundRequestList;
}

/**
 * `PENDING`: submitted, not yet acted on; can be cancelled. `PROCESSING`: approved, refund being processed. `REFUNDED`: refund complete and the eSIM was deactivated. `REJECTED`: support rejected the request (see `rejectionReason`, `rejectionNote`). `CANCELLED`: you cancelled the request before review.
 * @export
 */
export const RefundStatus = {
    Pending: 'PENDING',
    Processing: 'PROCESSING',
    Refunded: 'REFUNDED',
    Rejected: 'REJECTED',
    Cancelled: 'CANCELLED'
} as const;
export type RefundStatus = typeof RefundStatus[keyof typeof RefundStatus];

/**
 * Where to poll the new request.
 * @export
 * @interface RefundTracking
 */
export interface RefundTracking {
    /**
     * 
     * @type {string}
     * @memberof RefundTracking
     */
    method?: string;
    /**
     * 
     * @type {string}
     * @memberof RefundTracking
     */
    path?: string;
}
/**
 * The refund transaction, once refunded to the original payment method; null otherwise.
 * @export
 * @interface RefundTransaction
 */
export interface RefundTransaction {
    /**
     * Refund ID of the payment (for example a Stripe refund ID).
     * @type {string}
     * @memberof RefundTransaction
     */
    id?: string;
    /**
     * 
     * @type {string}
     * @memberof RefundTransaction
     */
    paymentMethod?: string;
    /**
     * 
     * @type {string}
     * @memberof RefundTransaction
     */
    paymentStatus?: string;
    /**
     * Unix seconds.
     * @type {number}
     * @memberof RefundTransaction
     */
    refundedAt?: number;
}
/**
 * The revoked voucher.
 * @export
 * @interface RevokeVoucherResponse
 */
export interface RevokeVoucherResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof RevokeVoucherResponse
     */
    status?: string;
    /**
     * 
     * @type {RevokedVoucher}
     * @memberof RevokeVoucherResponse
     */
    data?: RevokedVoucher;
}
/**
 * 
 * @export
 * @interface RevokedVoucher
 */
export interface RevokedVoucher {
    /**
     * 
     * @type {string}
     * @memberof RevokedVoucher
     */
    id?: string;
    /**
     * The voucher status after revoking, normally `CANCELLED`.
     * @type {string}
     * @memberof RevokedVoucher
     */
    status?: string;
}
/**
 * 
 * @export
 * @interface SendEsimSmsRequest
 */
export interface SendEsimSmsRequest {
    /**
     * The ICCID of the eSIM.
     * @type {string}
     * @memberof SendEsimSmsRequest
     */
    iccid: string;
    /**
     * The text to send.
     * @type {string}
     * @memberof SendEsimSmsRequest
     */
    message: string;
}
/**
 * 
 * @export
 * @interface SendEsimSmsResponse
 */
export interface SendEsimSmsResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof SendEsimSmsResponse
     */
    status?: string;
    /**
     * 
     * @type {string}
     * @memberof SendEsimSmsResponse
     */
    message?: string;
}
/**
 * Network coverage for a country.
 * @export
 * @interface Signal
 */
export interface Signal {
    /**
     * 
     * @type {string}
     * @memberof Signal
     */
    code?: string | null;
    /**
     * 
     * @type {string}
     * @memberof Signal
     */
    name?: string | null;
    /**
     * 
     * @type {Array<string>}
     * @memberof Signal
     */
    networks?: Array<string> | null;
    /**
     * 
     * @type {Array<string>}
     * @memberof Signal
     */
    carriers?: Array<string> | null;
}
/**
 * Whether the app is expected to work on the package's APN.
 * @export
 * @interface SocialAppAvailability
 */
export interface SocialAppAvailability {
    /**
     * 
     * @type {boolean}
     * @memberof SocialAppAvailability
     */
    android?: boolean;
    /**
     * 
     * @type {boolean}
     * @memberof SocialAppAvailability
     */
    ios?: boolean;
}
/**
 * Throttling details, in effect when `withThrottle` is `true`.
 * @export
 * @interface Throttle
 */
export interface Throttle {
    /**
     * 
     * @type {number}
     * @memberof Throttle
     */
    throttleSpeed?: number;
    /**
     * 
     * @type {string}
     * @memberof Throttle
     */
    throttleSpeedUnit?: string;
    /**
     * 
     * @type {number}
     * @memberof Throttle
     */
    throttleThreshold?: number;
    /**
     * 
     * @type {string}
     * @memberof Throttle
     */
    throttleThresholdUnit?: string;
}
/**
 * 
 * @export
 * @interface TopUpPackage
 */
export interface TopUpPackage {
    /**
     * Use it as `packageId` on `POST /api/esim/order/topup`.
     * @type {string}
     * @memberof TopUpPackage
     */
    packageId?: string | null;
    /**
     * 
     * @type {string}
     * @memberof TopUpPackage
     */
    _package?: string | null;
    /**
     * 
     * @type {string}
     * @memberof TopUpPackage
     */
    plan?: string | null;
    /**
     * 
     * @type {string}
     * @memberof TopUpPackage
     */
    activation?: string | null;
    /**
     * 
     * @type {number}
     * @memberof TopUpPackage
     */
    day?: number | null;
    /**
     * 
     * @type {number}
     * @memberof TopUpPackage
     */
    price?: number | null;
    /**
     * 
     * @type {boolean}
     * @memberof TopUpPackage
     */
    withHotspot?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof TopUpPackage
     */
    withDataRoaming?: boolean | null;
    /**
     * 
     * @type {boolean}
     * @memberof TopUpPackage
     */
    withDestinationInstall?: boolean | null;
    /**
     * If `false`, usage check is not supported; find instructions in the `notes` property.
     * @type {boolean}
     * @memberof TopUpPackage
     */
    withUsageCheck?: boolean;
    /**
     * 
     * @type {Apn}
     * @memberof TopUpPackage
     */
    apn?: Apn;
    /**
     * 
     * @type {TopUpPackageData}
     * @memberof TopUpPackage
     */
    data?: TopUpPackageData;
    /**
     * 
     * @type {TopUpPackageCall}
     * @memberof TopUpPackage
     */
    call?: TopUpPackageCall;
    /**
     * 
     * @type {TopUpPackageSms}
     * @memberof TopUpPackage
     */
    sms?: TopUpPackageSms;
    /**
     * 
     * @type {Array<string>}
     * @memberof TopUpPackage
     */
    notes?: Array<string>;
    /**
     * 
     * @type {boolean}
     * @memberof TopUpPackage
     */
    withTopUp?: boolean | null;
    /**
     * 
     * @type {PackageRequirements}
     * @memberof TopUpPackage
     */
    requirements?: PackageRequirements;
}
/**
 * 
 * @export
 * @interface TopUpPackageCall
 */
export interface TopUpPackageCall {
    /**
     * 
     * @type {boolean}
     * @memberof TopUpPackageCall
     */
    withCall?: boolean | null;
    /**
     * 
     * @type {string}
     * @memberof TopUpPackageCall
     */
    callType?: string | null;
    /**
     * 
     * @type {number}
     * @memberof TopUpPackageCall
     */
    callAmount?: number | null;
    /**
     * 
     * @type {string}
     * @memberof TopUpPackageCall
     */
    callUnit?: string | null;
}
/**
 * 
 * @export
 * @interface TopUpPackageData
 */
export interface TopUpPackageData {
    /**
     * 
     * @type {boolean}
     * @memberof TopUpPackageData
     */
    isUnlimited?: boolean | null;
    /**
     * 
     * @type {number}
     * @memberof TopUpPackageData
     */
    dataAmount?: number | null;
    /**
     * 
     * @type {string}
     * @memberof TopUpPackageData
     */
    dataUnit?: string | null;
}
/**
 * 
 * @export
 * @interface TopUpPackageSms
 */
export interface TopUpPackageSms {
    /**
     * 
     * @type {boolean}
     * @memberof TopUpPackageSms
     */
    withSMS?: boolean | null;
    /**
     * 
     * @type {string}
     * @memberof TopUpPackageSms
     */
    smsType?: string | null;
    /**
     * 
     * @type {number}
     * @memberof TopUpPackageSms
     */
    smsAmount?: number | null;
    /**
     * 
     * @type {string}
     * @memberof TopUpPackageSms
     */
    smsUnit?: string | null;
}
/**
 * Compatible top-up packages. Empty when none fits.
 * @export
 * @interface TopUpPackagesResponse
 */
export interface TopUpPackagesResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof TopUpPackagesResponse
     */
    status?: string;
    /**
     * 
     * @type {Array<TopUpPackage>}
     * @memberof TopUpPackagesResponse
     */
    data?: Array<TopUpPackage>;
}
/**
 * Every voucher endpoint returns the same voucher shape. Statuses: `ACTIVE` (minted, not yet claimed; can be redeemed and revoked), `REDEEMED` (claimed by a customer; can no longer be revoked), `CANCELLED` (revoked; the code and the eSIM behind it are dead).
 * @export
 * @interface Voucher
 */
export interface Voucher {
    /**
     * The ID of the voucher. Use it with Get Voucher and Revoke Voucher.
     * @type {string}
     * @memberof Voucher
     */
    id?: string;
    /**
     * The 12-character redemption code. This is what you hand to your customer.
     * @type {string}
     * @memberof Voucher
     */
    code?: string;
    /**
     * The redemption link, `https://www.getroamify.com/voucher/{code}`.
     * @type {string}
     * @memberof Voucher
     */
    redeemUrl?: string;
    /**
     * `ACTIVE`, `REDEEMED` or `CANCELLED`.
     * @type {string}
     * @memberof Voucher
     */
    status?: string;
    /**
     * The reference ID of the batch this voucher was minted in, or an empty string.
     * @type {string}
     * @memberof Voucher
     */
    referenceId?: string;
    /**
     * The ID of the eSIM package the voucher is worth.
     * @type {string}
     * @memberof Voucher
     */
    packageId?: string | null;
    /**
     * The display name of the package, for example `1 GB - 365 Days`.
     * @type {string}
     * @memberof Voucher
     */
    _package?: string | null;
    /**
     * The country or region the package covers.
     * @type {string}
     * @memberof Voucher
     */
    destination?: string | null;
    /**
     * The price of the package.
     * @type {number}
     * @memberof Voucher
     */
    price?: number | null;
    /**
     * The currency of `price`. Always `USD`.
     * @type {string}
     * @memberof Voucher
     */
    currency?: string;
    /**
     * The ID of the eSIM backing this voucher.
     * @type {string}
     * @memberof Voucher
     */
    esimId?: string | null;
    /**
     * The ID of the order the eSIM was created under.
     * @type {string}
     * @memberof Voucher
     */
    orderId?: string | null;
    /**
     * The note you stored on the batch, or an empty string.
     * @type {string}
     * @memberof Voucher
     */
    notes?: string;
    /**
     * The Unix timestamp of redemption, or `null` if the voucher has not been redeemed.
     * @type {number}
     * @memberof Voucher
     */
    redeemedAt?: number | null;
    /**
     * The Unix timestamp of when the voucher was created.
     * @type {number}
     * @memberof Voucher
     */
    createdAt?: number | null;
    /**
     * The Unix timestamp of when the voucher was last updated.
     * @type {number}
     * @memberof Voucher
     */
    updatedAt?: number | null;
}
/**
 * One voucher.
 * @export
 * @interface VoucherResponse
 */
export interface VoucherResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof VoucherResponse
     */
    status?: string;
    /**
     * 
     * @type {Voucher}
     * @memberof VoucherResponse
     */
    data?: Voucher;
}
/**
 * 
 * @export
 * @interface VouchersData
 */
export interface VouchersData {
    /**
     * Echoes back the `referenceId` you filtered on, or an empty string if you did not filter by one.
     * @type {string}
     * @memberof VouchersData
     */
    referenceId?: string;
    /**
     * 
     * @type {Array<Voucher>}
     * @memberof VouchersData
     */
    vouchers?: Array<Voucher>;
}
/**
 * Your vouchers, newest first.
 * @export
 * @interface VouchersResponse
 */
export interface VouchersResponse {
    /**
     * `success` when the request succeeds.
     * @type {string}
     * @memberof VouchersResponse
     */
    status?: string;
    /**
     * 
     * @type {VouchersData}
     * @memberof VouchersResponse
     */
    data?: VouchersData;
}
/**
 * Acknowledgement your endpoint returns with HTTP 200.
 * @export
 * @interface WebhookAck
 */
export interface WebhookAck {
    /**
     * 
     * @type {number}
     * @memberof WebhookAck
     */
    code?: number;
    /**
     * 
     * @type {string}
     * @memberof WebhookAck
     */
    status?: string;
}
