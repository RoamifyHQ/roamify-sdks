<?php
// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.

declare(strict_types=1);

namespace Roamify\Resources;

use Roamify\Transport;

/** The `refunds` resource of the Roamify client: 5 methods. */
final class RefundsResource
{
    /** @internal Made by the Roamify client. */
    public function __construct(private readonly Transport $transport)
    {
    }

    /**
     * Create a refund request. POST /api/refund
     *
     * @param \Roamify\Model\CreateRefundRequest|array $body the model, or an array with the API's field names
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function create(\Roamify\Model\CreateRefundRequest|array $body, array $options = []): \Roamify\Model\CreateRefundResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\RefundsApi::class,
            'operation' => 'createRefundRequest',
            'body' => 'createRefundRequest',
            'bodyType' => \Roamify\Model\CreateRefundRequest::class,
            'returns' => \Roamify\Model\CreateRefundResponse::class,
        ], body: $body, options: $options);
    }

    /**
     * Create refund requests in bulk. POST /api/refund/bulk
     *
     * @param \Roamify\Model\CreateBulkRefundRequest|array $body the model, or an array with the API's field names
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function createBulk(\Roamify\Model\CreateBulkRefundRequest|array $body, array $options = []): \Roamify\Model\BulkRefundResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\RefundsApi::class,
            'operation' => 'createBulkRefundRequests',
            'body' => 'createBulkRefundRequest',
            'bodyType' => \Roamify\Model\CreateBulkRefundRequest::class,
            'returns' => \Roamify\Model\BulkRefundResponse::class,
        ], body: $body, options: $options);
    }

    /**
     * Get a refund request. GET /api/refund
     *
     * @param array{refundId?: string, esimId?: string, iccid?: string} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function get(array $query = [], array $options = []): \Roamify\Model\RefundRequestResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\RefundsApi::class,
            'operation' => 'getRefundRequest',
            'query' => ['refundId' => 'string', 'esimId' => 'string', 'iccid' => 'string'],
            'returns' => \Roamify\Model\RefundRequestResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * List refund requests. GET /api/refunds
     *
     * @param array{status?: string, iccid?: string, esimId?: string, limit?: int, cursor?: string} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function list(array $query = [], array $options = []): \Roamify\Model\RefundRequestsResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\RefundsApi::class,
            'operation' => 'listRefundRequests',
            'query' => ['status' => 'ref', 'iccid' => 'string', 'esimId' => 'string', 'limit' => 'integer', 'cursor' => 'string'],
            'returns' => \Roamify\Model\RefundRequestsResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Cancel a refund request. PUT /api/refund/{refundId}/cancel
     *
     * @param string $refundId
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function cancel(string $refundId, array $options = []): \Roamify\Model\RefundRequestResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\RefundsApi::class,
            'operation' => 'cancelRefundRequest',
            'path' => ['refundId' => $refundId],
            'returns' => \Roamify\Model\RefundRequestResponse::class,
        ], options: $options);
    }
}
