// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code esims().getUsage(...)}: GET /api/esim/usage. Required: iccid. */
public final class EsimsGetUsageParams {
  private String iccid;

  /** The ICCID of the eSIM. */
  public EsimsGetUsageParams iccid(String iccid) {
    this.iccid = iccid;
    return this;
  }

  public String getIccid() {
    return iccid;
  }
}
