<?php
// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.

declare(strict_types=1);

namespace Roamify\Resources;

use Roamify\Transport;

/** The `balance` resource of the Roamify client: 1 method. */
final class BalanceResource
{
    /** @internal Made by the Roamify client. */
    public function __construct(private readonly Transport $transport)
    {
    }

    /**
     * Get account balance. GET /api/balance
     *
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function get(array $options = []): \Roamify\Model\BalanceResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\BalanceApi::class,
            'operation' => 'getBalance',
            'returns' => \Roamify\Model\BalanceResponse::class,
        ], options: $options);
    }
}
