<?php
// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.

declare(strict_types=1);

namespace Roamify\Resources;

use Roamify\Transport;

/** The `vouchers` resource of the Roamify client: 5 methods. */
final class VouchersResource
{
    /** @internal Made by the Roamify client. */
    public function __construct(private readonly Transport $transport)
    {
    }

    /**
     * Create vouchers. POST /api/esim/vouchers
     *
     * @param \Roamify\Model\CreateVouchersRequest|array $body the model, or an array with the API's field names
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function create(\Roamify\Model\CreateVouchersRequest|array $body, array $options = []): \Roamify\Model\CreateVouchersResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\VouchersApi::class,
            'operation' => 'createVouchers',
            'body' => 'createVouchersRequest',
            'bodyType' => \Roamify\Model\CreateVouchersRequest::class,
            'returns' => \Roamify\Model\CreateVouchersResponse::class,
        ], body: $body, options: $options);
    }

    /**
     * Get vouchers. GET /api/esim/vouchers
     *
     * @param array{referenceId?: string, status?: string, packageId?: string, limit?: int} $query
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function list(array $query = [], array $options = []): \Roamify\Model\VouchersResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\VouchersApi::class,
            'operation' => 'listVouchers',
            'query' => ['referenceId' => 'string', 'status' => 'string', 'packageId' => 'string', 'limit' => 'integer'],
            'returns' => \Roamify\Model\VouchersResponse::class,
        ], query: $query, options: $options);
    }

    /**
     * Get voucher. GET /api/esim/voucher/{voucherId}
     *
     * @param string $voucherId
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function get(string $voucherId, array $options = []): \Roamify\Model\VoucherResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\VouchersApi::class,
            'operation' => 'getVoucher',
            'path' => ['voucherId' => $voucherId],
            'returns' => \Roamify\Model\VoucherResponse::class,
        ], options: $options);
    }

    /**
     * Get voucher by code. GET /api/esim/voucher/code/{code}
     *
     * @param string $code
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function getByCode(string $code, array $options = []): \Roamify\Model\VoucherResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\VouchersApi::class,
            'operation' => 'getVoucherByCode',
            'path' => ['code' => $code],
            'returns' => \Roamify\Model\VoucherResponse::class,
        ], options: $options);
    }

    /**
     * Revoke voucher. PUT /api/esim/voucher/{voucherId}/revoke
     *
     * @param string $voucherId
     * @param array{timeout?: float|int} $options
     * @throws \Roamify\RoamifyException
     */
    public function revoke(string $voucherId, array $options = []): \Roamify\Model\RevokeVoucherResponse
    {
        return $this->transport->call([
            'api' => \Roamify\Api\VouchersApi::class,
            'operation' => 'revokeVoucher',
            'path' => ['voucherId' => $voucherId],
            'returns' => \Roamify\Model\RevokeVoucherResponse::class,
        ], options: $options);
    }
}
