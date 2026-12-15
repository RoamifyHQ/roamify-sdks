<?php
// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.

declare(strict_types=1);

namespace Roamify\Resources;

use Roamify\Transport;

/** The `insurance` resource of the Roamify client: 9 methods. */
final class InsuranceResource
{
    /** @internal Made by the Roamify client. */
    public function __construct(private readonly Transport $transport)
    {
    }

    /**
     * Get insurance countries. GET /api/insurance/countries
     *
     * @param array{geography?: string} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function listCountries(array $query = [], array $options = []): \Roamify\Model\InsuranceCountriesResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\InsuranceApi::class,
            'operation' => 'getInsuranceCountries',
            'query' => ['geography' => 'string'],
            'returns' => \Roamify\Model\InsuranceCountriesResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Get insurance packages. GET /api/insurance/packages
     *
     * @param array{geography?: string, country?: string, countryCode?: string, packageId?: string, day?: int} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function listPackages(array $query = [], array $options = []): \Roamify\Model\InsurancePackagesResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\InsuranceApi::class,
            'operation' => 'getInsurancePackages',
            'query' => ['geography' => 'string', 'country' => 'string', 'countryCode' => 'string', 'packageId' => 'string', 'day' => 'integer'],
            'returns' => \Roamify\Model\InsurancePackagesResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Get a single insurance package. GET /api/insurance/package
     *
     * @param array{packageId: string} $query packageId required
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function getPackage(array $query, array $options = []): \Roamify\Model\InsurancePackageResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\InsuranceApi::class,
            'operation' => 'getInsurancePackage',
            'query' => ['packageId' => 'string'],
            'returns' => \Roamify\Model\InsurancePackageResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Create insurance order. POST /api/insurance/order
     *
     * @param \Roamify\Model\CreateInsuranceOrderRequest|array $body the model, or an array with the API's field names
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function createOrder(\Roamify\Model\CreateInsuranceOrderRequest|array $body, array $options = []): \Roamify\Model\InsuranceOrderResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\InsuranceApi::class,
            'operation' => 'createInsuranceOrder',
            'body' => 'createInsuranceOrderRequest',
            'bodyType' => \Roamify\Model\CreateInsuranceOrderRequest::class,
            'returns' => \Roamify\Model\InsuranceOrderResponse::class,
        ], body: $body, options: $options);
    }

    /**
     * Get insurance order. GET /api/insurance/order
     *
     * @param array{orderId?: string, referenceId?: string} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function getOrder(array $query = [], array $options = []): \Roamify\Model\InsuranceOrderResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\InsuranceApi::class,
            'operation' => 'getInsuranceOrder',
            'query' => ['orderId' => 'string', 'referenceId' => 'string'],
            'returns' => \Roamify\Model\InsuranceOrderResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Get insurance orders. GET /api/insurance/orders
     *
     * @param array{status?: string, limit?: int} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function listOrders(array $query = [], array $options = []): \Roamify\Model\InsuranceOrdersResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\InsuranceApi::class,
            'operation' => 'listInsuranceOrders',
            'query' => ['status' => 'string', 'limit' => 'integer'],
            'returns' => \Roamify\Model\InsuranceOrdersResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Issue a reserved insurance policy to a named traveller. POST /api/insurance/apply
     *
     * @param \Roamify\Model\ApplyInsuranceRequest|array $body the model, or an array with the API's field names
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function issuePolicy(\Roamify\Model\ApplyInsuranceRequest|array $body, array $options = []): \Roamify\Model\InsurancePolicyResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\InsuranceApi::class,
            'operation' => 'applyInsurance',
            'body' => 'applyInsuranceRequest',
            'bodyType' => \Roamify\Model\ApplyInsuranceRequest::class,
            'returns' => \Roamify\Model\InsurancePolicyResponse::class,
        ], body: $body, options: $options);
    }

    /**
     * Get insurance policy. GET /api/insurance/policy
     *
     * @param array{policyId: string} $query policyId required
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function getPolicy(array $query, array $options = []): \Roamify\Model\InsurancePolicyResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\InsuranceApi::class,
            'operation' => 'getInsurancePolicy',
            'query' => ['policyId' => 'string'],
            'returns' => \Roamify\Model\InsurancePolicyResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Get insurance policies. GET /api/insurance/policies
     *
     * @param array{orderId?: string, status?: string, limit?: int} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function listPolicies(array $query = [], array $options = []): \Roamify\Model\InsurancePoliciesResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\InsuranceApi::class,
            'operation' => 'listInsurancePolicies',
            'query' => ['orderId' => 'string', 'status' => 'string', 'limit' => 'integer'],
            'returns' => \Roamify\Model\InsurancePoliciesResponse::class,
        ], query: $query, options: $options);
    }
}
