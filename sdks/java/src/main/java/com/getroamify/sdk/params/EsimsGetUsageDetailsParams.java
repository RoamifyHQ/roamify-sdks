// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code esims().getUsageDetails(...)}: GET /api/esim/usage/details. Required: iccid. */
public final class EsimsGetUsageDetailsParams {
  private String iccid;

  /** The ICCID of the eSIM. */
  public EsimsGetUsageDetailsParams iccid(String iccid) {
    this.iccid = iccid;
    return this;
  }

  public String getIccid() {
    return iccid;
  }
}
