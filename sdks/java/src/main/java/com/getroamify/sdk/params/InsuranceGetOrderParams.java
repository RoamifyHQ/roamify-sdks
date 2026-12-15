// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code insurance().getOrder(...)}: GET /api/insurance/order. All optional. */
public final class InsuranceGetOrderParams {
  private String orderId;
  private String referenceId;

  /** The ID of the insurance order. Provide exactly one of `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`. */
  public InsuranceGetOrderParams orderId(String orderId) {
    this.orderId = orderId;
    return this;
  }

  /** The reference ID of the insurance order. Provide exactly one of `orderId` or `referenceId`. Send exactly one of `orderId` and `referenceId`. */
  public InsuranceGetOrderParams referenceId(String referenceId) {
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
