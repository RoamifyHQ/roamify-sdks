// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code insurance().listOrders(...)}: GET /api/insurance/orders. All optional. */
public final class InsuranceListOrdersParams {
  private String status;
  private Integer limit;

  /** The status of the insurance orders to return. Matching is exact and case-sensitive. */
  public InsuranceListOrdersParams status(String status) {
    this.status = status;
    return this;
  }

  /** The number of insurance orders to return. */
  public InsuranceListOrdersParams limit(Integer limit) {
    this.limit = limit;
    return this;
  }

  public String getStatus() {
    return status;
  }

  public Integer getLimit() {
    return limit;
  }
}
