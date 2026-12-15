// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.
package com.getroamify.sdk.resources;

import com.getroamify.sdk.RequestOptions;
import com.getroamify.sdk.Transport;
import com.getroamify.sdk.api.RefundsApi;
import com.getroamify.sdk.model.BulkRefundResponse;
import com.getroamify.sdk.model.CreateBulkRefundRequest;
import com.getroamify.sdk.model.CreateRefundRequest;
import com.getroamify.sdk.model.CreateRefundResponse;
import com.getroamify.sdk.model.RefundRequestResponse;
import com.getroamify.sdk.model.RefundRequestsResponse;
import com.getroamify.sdk.params.RefundsGetParams;
import com.getroamify.sdk.params.RefundsListParams;
import java.util.Map;

/** The {@code refunds} resource of the Roamify client: 5 methods. */
public final class RefundsResource {
  private final Transport transport;
  private final RefundsApi refundsApi;

  /** Made by the Roamify client; use {@code roamify.refunds()}. */
  public RefundsResource(Transport transport) {
    this.transport = transport;
    this.refundsApi = new RefundsApi(transport.apiClient());
  }

  /** Create a refund request. POST /api/refund */
  public CreateRefundResponse create(CreateRefundRequest body) {
    return create(body, null);
  }

  public CreateRefundResponse create(CreateRefundRequest body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createRefundRequest", options, null, () -> refundsApi.createRefundRequest(body));
  }

  public CreateRefundResponse create(Map<String, ?> body) {
    return create(body, null);
  }

  public CreateRefundResponse create(Map<String, ?> body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createRefundRequest", options, body, () -> refundsApi.createRefundRequest(new CreateRefundRequest()));
  }

  /** Create refund requests in bulk. POST /api/refund/bulk */
  public BulkRefundResponse createMany(CreateBulkRefundRequest body) {
    return createMany(body, null);
  }

  public BulkRefundResponse createMany(CreateBulkRefundRequest body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createBulkRefundRequests", options, null, () -> refundsApi.createBulkRefundRequests(body));
  }

  public BulkRefundResponse createMany(Map<String, ?> body) {
    return createMany(body, null);
  }

  public BulkRefundResponse createMany(Map<String, ?> body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createBulkRefundRequests", options, body, () -> refundsApi.createBulkRefundRequests(new CreateBulkRefundRequest()));
  }

  /** Get a refund request. GET /api/refund */
  public RefundRequestResponse get() {
    return get(null, null);
  }

  public RefundRequestResponse get(RefundsGetParams params) {
    return get(params, null);
  }

  public RefundRequestResponse get(RefundsGetParams params, RequestOptions options) {
    RefundsGetParams p = params == null ? new RefundsGetParams() : params;
    return transport.call("getRefundRequest", options, null, () -> refundsApi.getRefundRequest(p.getRefundId(), p.getEsimId(), p.getIccid()));
  }

  /** List refund requests. GET /api/refunds */
  public RefundRequestsResponse list() {
    return list(null, null);
  }

  public RefundRequestsResponse list(RefundsListParams params) {
    return list(params, null);
  }

  public RefundRequestsResponse list(RefundsListParams params, RequestOptions options) {
    RefundsListParams p = params == null ? new RefundsListParams() : params;
    return transport.call("listRefundRequests", options, null, () -> refundsApi.listRefundRequests(p.getStatus(), p.getIccid(), p.getEsimId(), p.getLimit(), p.getCursor()));
  }

  /** Cancel a refund request. PUT /api/refund/{refundId}/cancel */
  public RefundRequestResponse cancel(String refundId) {
    return cancel(refundId, null);
  }

  public RefundRequestResponse cancel(String refundId, RequestOptions options) {
    Transport.require(refundId, "refundId");
    return transport.call("cancelRefundRequest", options, null, () -> refundsApi.cancelRefundRequest(refundId));
  }
}
