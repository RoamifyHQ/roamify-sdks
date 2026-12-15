<?php
// Hand-written (see .openapi-generator-ignore). The entry point of the SDK.

declare(strict_types=1);

namespace Roamify;

/**
 * The Roamify partner API client.
 *
 * ```php
 * $roamify = new Roamify(['apiKey' => getenv('ROAMIFY_API_KEY'), 'environment' => 'development']);
 * $packages = $roamify->esims->listPackages(['countryCode' => 'JP']);
 * ```
 */
final class Roamify
{
    public const VERSION = '0.1.0';
    public const USER_AGENT = 'roamify-php/' . self::VERSION;
    public const PRODUCTION_URL = 'https://api.getroamify.com';
    public const DEVELOPMENT_URL = 'https://api-dev.getroamify.com';
    /** An access token works only in the environment that issued it. */
    public const ENVIRONMENTS = ['production' => self::PRODUCTION_URL, 'development' => self::DEVELOPMENT_URL];

    public readonly Resources\HealthResource $health;
    public readonly Resources\EsimsResource $esims;
    public readonly Resources\OrdersResource $orders;
    public readonly Resources\BalanceResource $balance;
    public readonly Resources\VouchersResource $vouchers;
    public readonly Resources\RefundsResource $refunds;
    public readonly Resources\InsuranceResource $insurance;
    public readonly Resources\ExchangeRatesResource $exchangeRates;
    public readonly Resources\AffiliateResource $affiliate;

    /** The base URL every call goes to. */
    public readonly string $baseUrl;

    /**
     * @param string|array{apiKey?: string, environment?: 'production'|'development', baseUrl?: string, maxRetries?: int, timeout?: int|float, handler?: callable}|null $options
     *     The access token, or the options. Default key: the ROAMIFY_API_KEY environment variable. Default environment:
     *     production. baseUrl wins over environment. maxRetries: 0 (no retries). timeout: 60 seconds. handler: a Guzzle
     *     handler or HandlerStack (tests, proxies).
     * @throws \InvalidArgumentException when the key is missing or an option is not valid
     */
    public function __construct(string|array|null $options = null)
    {
        $transport = new Transport($options);
        $this->baseUrl = $transport->baseUrl;
        $this->health = new Resources\HealthResource($transport);
        $this->esims = new Resources\EsimsResource($transport);
        $this->orders = new Resources\OrdersResource($transport);
        $this->balance = new Resources\BalanceResource($transport);
        $this->vouchers = new Resources\VouchersResource($transport);
        $this->refunds = new Resources\RefundsResource($transport);
        $this->insurance = new Resources\InsuranceResource($transport);
        $this->exchangeRates = new Resources\ExchangeRatesResource($transport);
        $this->affiliate = new Resources\AffiliateResource($transport);
    }
}
