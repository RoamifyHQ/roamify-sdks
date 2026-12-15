// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code orders().get(...)}: GET /api/esim/order. All optional. */
public final class OrdersGetParams {
  private String orderId;
  private String referenceId;

  /** The ID of the eSIM order you want to retrieve. Provide either `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`. */
  public OrdersGetParams orderId(String orderId) {
    this.orderId = orderId;
    return this;
  }

  /** The reference ID of the eSIM order you want to retrieve. Provide either `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`. */
  public OrdersGetParams referenceId(String referenceId) {
    this.referenceId = referenceId;
    return this;
  }

  public String getOrderId() {
    return orderId;
  }

  public String getReferenceId() {
    return referenceId;
  }
}
