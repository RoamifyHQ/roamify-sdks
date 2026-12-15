// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.
package com.getroamify.sdk.resources;

import com.getroamify.sdk.RequestOptions;
import com.getroamify.sdk.Transport;
import com.getroamify.sdk.api.VouchersApi;
import com.getroamify.sdk.model.CreateVouchersRequest;
import com.getroamify.sdk.model.CreateVouchersResponse;
import com.getroamify.sdk.model.RevokeVoucherResponse;
import com.getroamify.sdk.model.VoucherResponse;
import com.getroamify.sdk.model.VouchersResponse;
import com.getroamify.sdk.params.VouchersListParams;
import java.util.Map;

/** The {@code vouchers} resource of the Roamify client: 5 methods. */
public final class VouchersResource {
  private final Transport transport;
  private final VouchersApi vouchersApi;

  /** Made by the Roamify client; use {@code roamify.vouchers()}. */
  public VouchersResource(Transport transport) {
    this.transport = transport;
    this.vouchersApi = new VouchersApi(transport.apiClient());
  }

  /** Create vouchers. POST /api/esim/vouchers */
  public CreateVouchersResponse create(CreateVouchersRequest body) {
    return create(body, null);
  }

  public CreateVouchersResponse create(CreateVouchersRequest body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createVouchers", options, null, () -> vouchersApi.createVouchers(body));
  }

  public CreateVouchersResponse create(Map<String, ?> body) {
    return create(body, null);
  }

  public CreateVouchersResponse create(Map<String, ?> body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createVouchers", options, body, () -> vouchersApi.createVouchers(new CreateVouchersRequest()));
  }

  /** Get vouchers. GET /api/esim/vouchers */
  public VouchersResponse list() {
    return list(null, null);
  }

  public VouchersResponse list(VouchersListParams params) {
    return list(params, null);
  }

  public VouchersResponse list(VouchersListParams params, RequestOptions options) {
    VouchersListParams p = params == null ? new VouchersListParams() : params;
    return transport.call("listVouchers", options, null, () -> vouchersApi.listVouchers(p.getReferenceId(), p.getStatus(), p.getPackageId(), p.getLimit()));
  }

  /** Get voucher. GET /api/esim/voucher/{voucherId} */
  public VoucherResponse get(String voucherId) {
    return get(voucherId, null);
  }

  public VoucherResponse get(String voucherId, RequestOptions options) {
    Transport.require(voucherId, "voucherId");
    return transport.call("getVoucher", options, null, () -> vouchersApi.getVoucher(voucherId));
  }

  /** Get voucher by code. GET /api/esim/voucher/code/{code} */
  public VoucherResponse getByCode(String code) {
    return getByCode(code, null);
  }

  public VoucherResponse getByCode(String code, RequestOptions options) {
    Transport.require(code, "code");
    return transport.call("getVoucherByCode", options, null, () -> vouchersApi.getVoucherByCode(code));
  }

  /** Revoke voucher. PUT /api/esim/voucher/{voucherId}/revoke */
  public RevokeVoucherResponse revoke(String voucherId) {
    return revoke(voucherId, null);
  }

  public RevokeVoucherResponse revoke(String voucherId, RequestOptions options) {
    Transport.require(voucherId, "voucherId");
    return transport.call("revokeVoucher", options, null, () -> vouchersApi.revokeVoucher(voucherId));
  }
}
