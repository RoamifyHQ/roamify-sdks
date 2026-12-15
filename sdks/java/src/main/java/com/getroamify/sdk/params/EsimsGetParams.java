// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code esims().get(...)}: GET /api/esim. All optional. */
public final class EsimsGetParams {
  private String iccid;
  private String esimId;

  /** The ICCID of the eSIM. Provide either `iccid` or `esimId`, but not both. Send exactly one of `iccid` and `esimId`. */
  public EsimsGetParams iccid(String iccid) {
    this.iccid = iccid;
    return this;
  }

  /** The ID of the eSIM. Provide either `iccid` or `esimId`, but not both. Send exactly one of `iccid` and `esimId`. */
  public EsimsGetParams esimId(String esimId) {
    this.esimId = esimId;
    return this;
  }

  public String getIccid() {
    return iccid;
  }

  public String getEsimId() {
    return esimId;
  }
}
