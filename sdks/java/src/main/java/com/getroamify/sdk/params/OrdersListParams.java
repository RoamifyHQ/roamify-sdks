// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code orders().list(...)}: GET /api/esim/orders. All optional. */
public final class OrdersListParams {
  private String status;
  private Integer limit;

  /** The status of the eSIM orders: `PENDING`, `COMPLETED`, `ARCHIVED`, `CANCELLED`, `REFUNDED`, or `REQUIRE_ACTION` (orders that require action). One of: PENDING, COMPLETED, ARCHIVED, CANCELLED, REFUNDED, REQUIRE_ACTION. */
  public OrdersListParams status(String status) {
    this.status = status;
    return this;
  }

  /** The number of eSIM orders to return. */
  public OrdersListParams limit(Integer limit) {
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
