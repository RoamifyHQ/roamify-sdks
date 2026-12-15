// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code insurance().listCountries(...)}: GET /api/insurance/countries. All optional. */
public final class InsuranceListCountriesParams {
  private String geography;

  /** Filter countries by geography scope. Matching is case-insensitive. One of: local, regional, global. */
  public InsuranceListCountriesParams geography(String geography) {
    this.geography = geography;
    return this;
  }

  public String getGeography() {
    return geography;
  }
}
