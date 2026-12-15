// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code insurance().getPolicy(...)}: GET /api/insurance/policy. Required: policyId. */
public final class InsuranceGetPolicyParams {
  private String policyId;

  /** The ID of the insurance policy you want to retrieve. */
  public InsuranceGetPolicyParams policyId(String policyId) {
    this.policyId = policyId;
    return this;
  }

  public String getPolicyId() {
    return policyId;
  }
}
