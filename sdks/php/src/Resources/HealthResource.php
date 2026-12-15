<?php
// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.

declare(strict_types=1);

namespace Roamify\Resources;

use Roamify\Transport;

/** The `health` resource of the Roamify client: 1 method. */
final class HealthResource
{
    /** @internal Made by the Roamify client. */
    public function __construct(private readonly Transport $transport)
    {
    }

    /**
     * Check API health. GET /api/health
     *
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function check(array $options = []): \Roamify\Model\HealthResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\HealthApi::class,
            'operation' => 'getHealth',
            'returns' => \Roamify\Model\HealthResponse::class,
        ], options: $options);
    }
}
