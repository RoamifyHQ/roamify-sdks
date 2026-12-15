// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code insurance().listPolicies(...)}: GET /api/insurance/policies. All optional. */
public final class InsuranceListPoliciesParams {
  private String orderId;
  private String status;
  private Integer limit;

  /** Return only the policies reserved through this order. */
  public InsuranceListPoliciesParams orderId(String orderId) {
    this.orderId = orderId;
    return this;
  }

  /** Only policies with this status: `NEW`, `PENDING`, `ISSUED`, `ACTIVE`, `EXPIRED`, `CANCELLED`, `REQUIRE_ACTION` or `UNKNOWN`. */
  public InsuranceListPoliciesParams status(String status) {
    this.status = status;
    return this;
  }

  /** The number of policies to return. */
  public InsuranceListPoliciesParams limit(Integer limit) {
    this.limit = limit;
    return this;
  }

  public String getOrderId() {
    return orderId;
  }

  public String getStatus() {
    return status;
  }

  public Integer getLimit() {
    return limit;
  }
}
