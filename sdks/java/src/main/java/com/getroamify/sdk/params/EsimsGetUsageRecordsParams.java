// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code esims().getUsageRecords(...)}: GET /api/esim/usage/details. Required: iccid. */
public final class EsimsGetUsageRecordsParams {
  private String iccid;

  /** The ICCID of the eSIM. */
  public EsimsGetUsageRecordsParams iccid(String iccid) {
    this.iccid = iccid;
    return this;
  }

  public String getIccid() {
    return iccid;
  }
}
