// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code refunds().get(...)}: GET /api/refund. All optional. */
public final class RefundsGetParams {
  private String refundId;
  private String esimId;
  private String iccid;

  /** The request. Send exactly one of `refundId`, `esimId` or `iccid`. Send exactly one of `refundId`, `esimId` and `iccid`. */
  public RefundsGetParams refundId(String refundId) {
    this.refundId = refundId;
    return this;
  }

  /** Returns the newest request for that eSIM. Send exactly one of `refundId`, `esimId` and `iccid`. */
  public RefundsGetParams esimId(String esimId) {
    this.esimId = esimId;
    return this;
  }

  /** Returns the newest request for that ICCID. Send exactly one of `refundId`, `esimId` and `iccid`. */
  public RefundsGetParams iccid(String iccid) {
    this.iccid = iccid;
    return this;
  }

  public String getRefundId() {
    return refundId;
  }

  public String getEsimId() {
    return esimId;
  }

  public String getIccid() {
    return iccid;
  }
}
