/// Client library for the Roamify partner API: eSIM catalog and orders, eSIM profiles and usage, vouchers,
/// refunds, travel insurance, exchange rates and affiliate packages.
///
/// Hand-written entry point (listed in .openapi-generator-ignore). The models come from the generated
/// `api.dart`; its own HTTP layer (`ApiClient` and the `*Api` classes) is not part of this SDK's API.
library;

export 'api.dart'
    hide
        ApiClient,
        defaultApiClient,
        DeserializationMessage,
        decodeAsync,
        deserializeAsync,
        serializeAsync,
        parameterToString,
        mapValueOfType,
        mapCastOfType,
        mapDateTime,
        ApiException,
        QueryParam,
        Authentication,
        ApiKeyAuth,
        HttpBasicAuth,
        HttpBearerAuth,
        HttpBearerAuthProvider,
        OAuth,
        AffiliateApi,
        BalanceApi,
        ESIMCatalogApi,
        ESIMsApi,
        ExchangeRatesApi,
        HealthApi,
        InsuranceApi,
        OrdersApi,
        RefundsApi,
        VouchersApi;
export 'src/client.dart' show Roamify;
export 'src/environment.dart' show RoamifyEnvironment;
export 'src/exception.dart'
    show
        RoamifyException,
        BadRequestException,
        AuthenticationException,
        PermissionDeniedException,
        NotFoundException,
        ConflictException,
        UnprocessableEntityException,
        RateLimitException,
        InternalServerException,
        ApiConnectionException,
        ApiTimeoutException;
export 'src/resources.dart';
export 'src/webhooks.dart' show Webhooks, webhookSignatureHeader;
