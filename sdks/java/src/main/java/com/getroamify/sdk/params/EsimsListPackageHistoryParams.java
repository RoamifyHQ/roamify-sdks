// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code esims().listPackageHistory(...)}: GET /api/esim/history. Required: iccid. */
public final class EsimsListPackageHistoryParams {
  private String iccid;

  /** The ICCID of the eSIM. */
  public EsimsListPackageHistoryParams iccid(String iccid) {
    this.iccid = iccid;
    return this;
  }

  public String getIccid() {
    return iccid;
  }
}
