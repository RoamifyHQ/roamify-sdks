// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

import com.getroamify.sdk.model.RefundStatus;

/** Query parameters of {@code refunds().list(...)}: GET /api/refunds. All optional. */
public final class RefundsListParams {
  private RefundStatus status;
  private String iccid;
  private String esimId;
  private Integer limit;
  private String cursor;

  /** Only requests with this status. */
  public RefundsListParams status(RefundStatus status) {
    this.status = status;
    return this;
  }

  /** Only requests for that eSIM. Send at most one of `iccid` or `esimId`. Send at most one of `esimId` and `iccid`. */
  public RefundsListParams iccid(String iccid) {
    this.iccid = iccid;
    return this;
  }

  /** Only requests for that eSIM. Send at most one of `iccid` or `esimId`. Send at most one of `esimId` and `iccid`. */
  public RefundsListParams esimId(String esimId) {
    this.esimId = esimId;
    return this;
  }

  /** Page size, from 1 to 100. */
  public RefundsListParams limit(Integer limit) {
    this.limit = limit;
    return this;
  }

  /** The `nextCursor` of the previous page. */
  public RefundsListParams cursor(String cursor) {
    this.cursor = cursor;
    return this;
  }

  public RefundStatus getStatus() {
    return status;
  }

  public String getIccid() {
    return iccid;
  }

  public String getEsimId() {
    return esimId;
  }

  public Integer getLimit() {
    return limit;
  }

  public String getCursor() {
    return cursor;
  }
}
