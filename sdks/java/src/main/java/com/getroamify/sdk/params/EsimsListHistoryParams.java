// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code esims().listHistory(...)}: GET /api/esim/history. Required: iccid. */
public final class EsimsListHistoryParams {
  private String iccid;

  /** The ICCID of the eSIM. */
  public EsimsListHistoryParams iccid(String iccid) {
    this.iccid = iccid;
    return this;
  }

  public String getIccid() {
    return iccid;
  }
}
