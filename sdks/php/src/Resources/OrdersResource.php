<?php
// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.

declare(strict_types=1);

namespace Roamify\Resources;

use Roamify\Transport;

/** The `orders` resource of the Roamify client: 5 methods. */
final class OrdersResource
{
    /** @internal Made by the Roamify client. */
    public function __construct(private readonly Transport $transport)
    {
    }

    /**
     * Create eSIM order. POST /api/esim/order
     *
     * @param \Roamify\Model\CreateEsimOrderRequest|array $body the model, or an array with the API's field names
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function create(\Roamify\Model\CreateEsimOrderRequest|array $body, array $options = []): \Roamify\Model\EsimOrderResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\OrdersApi::class,
            'operation' => 'createEsimOrder',
            'body' => 'createEsimOrderRequest',
            'bodyType' => \Roamify\Model\CreateEsimOrderRequest::class,
            'returns' => \Roamify\Model\EsimOrderResponse::class,
        ], body: $body, options: $options);
    }

    /**
     * Create instant eSIM order. POST /api/esim/order/instant
     *
     * @param \Roamify\Model\CreateEsimOrderRequest|array $body the model, or an array with the API's field names
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function createInstant(\Roamify\Model\CreateEsimOrderRequest|array $body, array $options = []): \Roamify\Model\InstantEsimOrderResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\OrdersApi::class,
            'operation' => 'createInstantEsimOrder',
            'body' => 'createEsimOrderRequest',
            'bodyType' => \Roamify\Model\CreateEsimOrderRequest::class,
            'returns' => \Roamify\Model\InstantEsimOrderResponse::class,
        ], body: $body, options: $options);
    }

    /**
     * Create top-up order. POST /api/esim/order/topup
     *
     * @param \Roamify\Model\CreateTopUpOrderRequest|array $body the model, or an array with the API's field names
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function createTopUp(\Roamify\Model\CreateTopUpOrderRequest|array $body, array $options = []): \Roamify\Model\EsimOrderResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\OrdersApi::class,
            'operation' => 'createTopUpOrder',
            'body' => 'createTopUpOrderRequest',
            'bodyType' => \Roamify\Model\CreateTopUpOrderRequest::class,
            'returns' => \Roamify\Model\EsimOrderResponse::class,
        ], body: $body, options: $options);
    }

    /**
     * Get eSIM order. GET /api/esim/order
     *
     * @param array{orderId?: string, referenceId?: string} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function get(array $query = [], array $options = []): \Roamify\Model\EsimOrderResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\OrdersApi::class,
            'operation' => 'getEsimOrder',
            'query' => ['orderId' => 'string', 'referenceId' => 'string'],
            'returns' => \Roamify\Model\EsimOrderResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Get eSIM orders. GET /api/esim/orders
     *
     * @param array{status?: string, limit?: int} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function list(array $query = [], array $options = []): \Roamify\Model\EsimOrdersResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\OrdersApi::class,
            'operation' => 'listEsimOrders',
            'query' => ['status' => 'string', 'limit' => 'integer'],
            'returns' => \Roamify\Model\EsimOrdersResponse::class,
        ], query: $query, options: $options);
    }
}
