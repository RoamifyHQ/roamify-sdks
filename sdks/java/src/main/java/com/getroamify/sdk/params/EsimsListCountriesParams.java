// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code esims().listCountries(...)}: GET /api/esim/countries. All optional. */
public final class EsimsListCountriesParams {
  private String geography;

  /** Filter countries by geography scope. One of: local, regional, global. */
  public EsimsListCountriesParams geography(String geography) {
    this.geography = geography;
    return this;
  }

  public String getGeography() {
    return geography;
  }
}
