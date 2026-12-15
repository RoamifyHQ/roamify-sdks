<?php
// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.

declare(strict_types=1);

namespace Roamify\Resources;

use Roamify\Transport;

/** The `affiliate` resource of the Roamify client: 1 method. */
final class AffiliateResource
{
    /** @internal Made by the Roamify client. */
    public function __construct(private readonly Transport $transport)
    {
    }

    /**
     * List packages with your affiliate referral links. GET /api/esim/{partnerSlug}/packages
     *
     * @param string $partnerSlug
     * @param array{countryCode?: string, country?: string, code?: string, geography?: string, days?: int, gbs?: float|int, isUnlimited?: bool, packageId?: string} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function listLinks(string $partnerSlug, array $query = [], array $options = []): \Roamify\Model\AffiliatePackagesResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\AffiliateApi::class,
            'operation' => 'getAffiliatePackages',
            'path' => ['partnerSlug' => $partnerSlug],
            'query' => ['countryCode' => 'string', 'country' => 'string', 'code' => 'string', 'geography' => 'string', 'days' => 'integer', 'gbs' => 'number', 'isUnlimited' => 'boolean', 'packageId' => 'string'],
            'returns' => \Roamify\Model\AffiliatePackagesResponse::class,
        ], query: $query, options: $options);
    }
}
