// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code esims().listEvents(...)}: GET /api/esim/events. All optional. */
public final class EsimsListEventsParams {
  private String iccid;
  private String esimId;
  private String referenceId;

  /** The ICCID of the eSIM. At least one of `iccid`, `esimId`, or `referenceId` is required. Send exactly one of `iccid`, `esimId` and `referenceId`. */
  public EsimsListEventsParams iccid(String iccid) {
    this.iccid = iccid;
    return this;
  }

  /** The esimId provided by Roamify. Send exactly one of `iccid`, `esimId` and `referenceId`. */
  public EsimsListEventsParams esimId(String esimId) {
    this.esimId = esimId;
    return this;
  }

  /** The referenceId provided by you when creating the order. Send exactly one of `iccid`, `esimId` and `referenceId`. */
  public EsimsListEventsParams referenceId(String referenceId) {
    this.referenceId = referenceId;
    return this;
  }

  public String getIccid() {
    return iccid;
  }

  public String getEsimId() {
    return esimId;
  }

  public String getReferenceId() {
    return referenceId;
  }
}
