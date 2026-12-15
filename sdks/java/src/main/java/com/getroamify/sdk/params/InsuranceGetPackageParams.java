// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code insurance().getPackage(...)}: GET /api/insurance/package. Required: packageId. */
public final class InsuranceGetPackageParams {
  private String packageId;

  /** The ID of the insurance package you want to retrieve. */
  public InsuranceGetPackageParams packageId(String packageId) {
    this.packageId = packageId;
    return this;
  }

  public String getPackageId() {
    return packageId;
  }
}
