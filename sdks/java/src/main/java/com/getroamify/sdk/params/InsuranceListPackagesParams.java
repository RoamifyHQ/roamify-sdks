// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code insurance().listPackages(...)}: GET /api/insurance/packages. All optional. */
public final class InsuranceListPackagesParams {
  private String geography;
  private String country;
  private String countryCode;
  private String packageId;
  private Integer day;

  /** The geography of the insurance packages. Matching is case-insensitive. One of: local, regional, global. */
  public InsuranceListPackagesParams geography(String geography) {
    this.geography = geography;
    return this;
  }

  /** Full country name filter. Use the `name` value from `GET /api/insurance/countries`. */
  public InsuranceListPackagesParams country(String country) {
    this.country = country;
    return this;
  }

  /** ISO country code filter. Use the `code` value from `GET /api/insurance/countries`. */
  public InsuranceListPackagesParams countryCode(String countryCode) {
    this.countryCode = countryCode;
    return this;
  }

  /** The ID of a specific insurance package. */
  public InsuranceListPackagesParams packageId(String packageId) {
    this.packageId = packageId;
    return this;
  }

  /** The coverage duration in days. Only packages whose `day` matches exactly are returned. */
  public InsuranceListPackagesParams day(Integer day) {
    this.day = day;
    return this;
  }

  public String getGeography() {
    return geography;
  }

  public String getCountry() {
    return country;
  }

  public String getCountryCode() {
    return countryCode;
  }

  public String getPackageId() {
    return packageId;
  }

  public Integer getDay() {
    return day;
  }
}
