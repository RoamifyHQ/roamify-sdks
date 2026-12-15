<?php
// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.

declare(strict_types=1);

namespace Roamify\Resources;

use Roamify\Transport;

/** The `esims` resource of the Roamify client: 13 methods. */
final class EsimsResource
{
    /** @internal Made by the Roamify client. */
    public function __construct(private readonly Transport $transport)
    {
    }

    /**
     * Get eSIM supported countries. GET /api/esim/countries
     *
     * @param array{geography?: string} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function listCountries(array $query = [], array $options = []): \Roamify\Model\EsimCountriesResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\ESIMCatalogApi::class,
            'operation' => 'getEsimCountries',
            'query' => ['geography' => 'string'],
            'returns' => \Roamify\Model\EsimCountriesResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Get eSIM packages. GET /api/esim/packages
     *
     * @param array{page?: int, pageSize?: int, country?: string, countryCode?: string, code?: string, geography?: string, days?: int, gbs?: float|int, isUnlimited?: bool, packageId?: string} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function listPackages(array $query = [], array $options = []): \Roamify\Model\EsimPackagesResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\ESIMCatalogApi::class,
            'operation' => 'getEsimPackages',
            'query' => ['page' => 'integer', 'pageSize' => 'integer', 'country' => 'string', 'countryCode' => 'string', 'code' => 'string', 'geography' => 'string', 'days' => 'integer', 'gbs' => 'number', 'isUnlimited' => 'boolean', 'packageId' => 'string'],
            'returns' => \Roamify\Model\EsimPackagesResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Get eSIM compatible devices. GET /api/compatible-devices
     *
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function listDevices(array $options = []): \Roamify\Model\CompatibleDevicesResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\ESIMCatalogApi::class,
            'operation' => 'getCompatibleDevices',
            'returns' => \Roamify\Model\CompatibleDevicesResponse::class,
        ], options: $options);
    }

    /**
     * Provision an eSIM profile. POST /api/esim/apply
     *
     * @param \Roamify\Model\ApplyEsimProfileRequest|array $body the model, or an array with the API's field names
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function provision(\Roamify\Model\ApplyEsimProfileRequest|array $body, array $options = []): \Roamify\Model\ApplyEsimProfileResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\ESIMsApi::class,
            'operation' => 'applyEsimProfile',
            'body' => 'applyEsimProfileRequest',
            'bodyType' => \Roamify\Model\ApplyEsimProfileRequest::class,
            'returns' => \Roamify\Model\ApplyEsimProfileResponse::class,
        ], body: $body, options: $options);
    }

    /**
     * Get eSIM by ICCID or eSIM ID. GET /api/esim
     *
     * @param array{iccid?: string, esimId?: string} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function get(array $query = [], array $options = []): \Roamify\Model\EsimResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\ESIMsApi::class,
            'operation' => 'getEsim',
            'query' => ['iccid' => 'string', 'esimId' => 'string'],
            'returns' => \Roamify\Model\EsimResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Get eSIMs list. GET /api/esims
     *
     * @param array{status?: string, limit?: int, referenceId?: string} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function list(array $query = [], array $options = []): \Roamify\Model\EsimsResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\ESIMsApi::class,
            'operation' => 'listEsims',
            'query' => ['status' => 'string', 'limit' => 'integer', 'referenceId' => 'string'],
            'returns' => \Roamify\Model\EsimsResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Get eSIM usage. GET /api/esim/usage
     *
     * @param array{iccid: string} $query iccid required
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function getUsage(array $query, array $options = []): \Roamify\Model\EsimUsageResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\ESIMsApi::class,
            'operation' => 'getEsimUsage',
            'query' => ['iccid' => 'string'],
            'returns' => \Roamify\Model\EsimUsageResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Get eSIM usage details. GET /api/esim/usage/details
     *
     * @param array{iccid: string} $query iccid required
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function getUsageRecords(array $query, array $options = []): \Roamify\Model\EsimUsageDetailsResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\ESIMsApi::class,
            'operation' => 'getEsimUsageDetails',
            'query' => ['iccid' => 'string'],
            'returns' => \Roamify\Model\EsimUsageDetailsResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Get eSIM compatible top-ups. GET /api/esim/topup/packages
     *
     * @param array{iccid: string, days?: int, gbs?: float|int, isUnlimited?: bool, packageId?: string} $query iccid required
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function listTopUps(array $query, array $options = []): \Roamify\Model\TopUpPackagesResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\ESIMsApi::class,
            'operation' => 'getCompatibleTopUpPackages',
            'query' => ['iccid' => 'string', 'days' => 'integer', 'gbs' => 'number', 'isUnlimited' => 'boolean', 'packageId' => 'string'],
            'returns' => \Roamify\Model\TopUpPackagesResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Get eSIM packages history. GET /api/esim/history
     *
     * @param array{iccid: string} $query iccid required
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function listPackageHistory(array $query, array $options = []): \Roamify\Model\EsimPackagesHistoryResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\ESIMsApi::class,
            'operation' => 'getEsimPackagesHistory',
            'query' => ['iccid' => 'string'],
            'returns' => \Roamify\Model\EsimPackagesHistoryResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Send SMS. POST /api/esim/sms
     *
     * @param \Roamify\Model\SendEsimSmsRequest|array $body the model, or an array with the API's field names
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function sendSms(\Roamify\Model\SendEsimSmsRequest|array $body, array $options = []): \Roamify\Model\SendEsimSmsResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\ESIMsApi::class,
            'operation' => 'sendEsimSms',
            'body' => 'sendEsimSmsRequest',
            'bodyType' => \Roamify\Model\SendEsimSmsRequest::class,
            'returns' => \Roamify\Model\SendEsimSmsResponse::class,
        ], body: $body, options: $options);
    }

    /**
     * Create a hosted installation guide link. POST /api/esim/link
     *
     * @param \Roamify\Model\CreateEsimLinkRequest|array $body the model, or an array with the API's field names
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function createInstallGuide(\Roamify\Model\CreateEsimLinkRequest|array $body, array $options = []): \Roamify\Model\EsimLinkResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\ESIMsApi::class,
            'operation' => 'createEsimLink',
            'body' => 'createEsimLinkRequest',
            'bodyType' => \Roamify\Model\CreateEsimLinkRequest::class,
            'returns' => \Roamify\Model\EsimLinkResponse::class,
        ], body: $body, options: $options);
    }

    /**
     * Get eSIM events. GET /api/esim/events
     *
     * @param array{iccid?: string, esimId?: string, referenceId?: string} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function listEvents(array $query = [], array $options = []): \Roamify\Model\EsimEvents
    {
        return $this->transport->call([
            'api' => \Roamify\Api\ESIMsApi::class,
            'operation' => 'getEsimEvents',
            'query' => ['iccid' => 'string', 'esimId' => 'string', 'referenceId' => 'string'],
            'returns' => \Roamify\Model\EsimEvents::class,
        ], query: $query, options: $options);
    }
}
