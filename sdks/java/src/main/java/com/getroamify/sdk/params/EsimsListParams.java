// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code esims().list(...)}: GET /api/esims. All optional. */
public final class EsimsListParams {
  private String status;
  private Integer limit;
  private String referenceId;

  /** Filter by status: `NEW` (not yet processed), `READY` (ready to be downloaded), `INSTALLED`, `REVOKED`, `EXPIRED` or `UNKNOWN`. One of: NEW, READY, INSTALLED, REVOKED, EXPIRED, UNKNOWN. */
  public EsimsListParams status(String status) {
    this.status = status;
    return this;
  }

  /** The number of eSIMs to return. */
  public EsimsListParams limit(Integer limit) {
    this.limit = limit;
    return this;
  }

  /** Only the eSIMs of the order created with this `referenceId`. `status` and `limit` are then ignored, `data` becomes `{"esims": [...]}`, and an unknown `referenceId` answers `404`. */
  public EsimsListParams referenceId(String referenceId) {
    this.referenceId = referenceId;
    return this;
  }

  public String getStatus() {
    return status;
  }

  public Integer getLimit() {
    return limit;
  }

  public String getReferenceId() {
    return referenceId;
  }
}
