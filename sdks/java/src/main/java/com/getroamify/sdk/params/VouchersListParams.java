// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code vouchers().list(...)}: GET /api/esim/vouchers. All optional. */
public final class VouchersListParams {
  private String referenceId;
  private String status;
  private String packageId;
  private Integer limit;

  /** Return only the vouchers minted under this reference ID. */
  public VouchersListParams referenceId(String referenceId) {
    this.referenceId = referenceId;
    return this;
  }

  /** Return only the vouchers in this status, in uppercase. One of: ACTIVE, REDEEMED, CANCELLED. */
  public VouchersListParams status(String status) {
    this.status = status;
    return this;
  }

  /** Return only the vouchers for this package. */
  public VouchersListParams packageId(String packageId) {
    this.packageId = packageId;
    return this;
  }

  /** The maximum number of vouchers to return. A whole number of at least 1. */
  public VouchersListParams limit(Integer limit) {
    this.limit = limit;
    return this;
  }

  public String getReferenceId() {
    return referenceId;
  }

  public String getStatus() {
    return status;
  }

  public String getPackageId() {
    return packageId;
  }

  public Integer getLimit() {
    return limit;
  }
}
