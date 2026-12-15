<?php
// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.

declare(strict_types=1);

namespace Roamify\Resources;

use Roamify\Transport;

/** The `exchangeRates` resource of the Roamify client: 2 methods. */
final class ExchangeRatesResource
{
    /** @internal Made by the Roamify client. */
    public function __construct(private readonly Transport $transport)
    {
    }

    /**
     * Get supported currencies. GET /api/currencies
     *
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function listCurrencies(array $options = []): \Roamify\Model\CurrenciesResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\ExchangeRatesApi::class,
            'operation' => 'getCurrencies',
            'returns' => \Roamify\Model\CurrenciesResponse::class,
        ], options: $options);
    }

    /**
     * Get exchange rates. GET /api/rates
     *
     * @param array{source?: string, target?: string, datetime?: string, from?: string, to?: string, interval?: string} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function get(array $query = [], array $options = []): \Roamify\Model\ExchangeRatesResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\ExchangeRatesApi::class,
            'operation' => 'getExchangeRates',
            'query' => ['source' => 'string', 'target' => 'string', 'datetime' => 'string', 'from' => 'string', 'to' => 'string', 'interval' => 'string'],
            'returns' => \Roamify\Model\ExchangeRatesResponse::class,
        ], query: $query, options: $options);
    }
}
