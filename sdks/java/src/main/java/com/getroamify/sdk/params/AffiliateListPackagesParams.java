// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

import java.math.BigDecimal;

/** Query parameters of {@code affiliate().listPackages(...)}: GET /api/esim/{partnerSlug}/packages. All optional. */
public final class AffiliateListPackagesParams {
  private String countryCode;
  private String country;
  private String code;
  private String geography;
  private Integer days;
  private BigDecimal gbs;
  private Boolean isUnlimited;
  private String packageId;

  /** Only destinations with this country code. */
  public AffiliateListPackagesParams countryCode(String countryCode) {
    this.countryCode = countryCode;
    return this;
  }

  /** Alias of `countryCode` (affiliates have always sent the code here). Used only when `countryCode` is absent. */
  public AffiliateListPackagesParams country(String country) {
    this.country = country;
    return this;
  }

  /** Only destinations whose network coverage includes this country code. */
  public AffiliateListPackagesParams code(String code) {
    this.code = code;
    return this;
  }

  /** `local`, `regional` or `global`. One of: local, regional, global. */
  public AffiliateListPackagesParams geography(String geography) {
    this.geography = geography;
    return this;
  }

  /** Only packages valid for exactly this many days. */
  public AffiliateListPackagesParams days(Integer days) {
    this.days = days;
    return this;
  }

  /** Only packages with exactly this much data, in GB. */
  public AffiliateListPackagesParams gbs(Number gbs) {
    this.gbs = gbs == null ? null : (gbs instanceof BigDecimal ? (BigDecimal) gbs : new BigDecimal(gbs.toString()));
    return this;
  }

  /** Send `true` to return only unlimited packages. */
  public AffiliateListPackagesParams isUnlimited(Boolean isUnlimited) {
    this.isUnlimited = isUnlimited;
    return this;
  }

  /** Only the package with this ID. */
  public AffiliateListPackagesParams packageId(String packageId) {
    this.packageId = packageId;
    return this;
  }

  public String getCountryCode() {
    return countryCode;
  }

  public String getCountry() {
    return country;
  }

  public String getCode() {
    return code;
  }

  public String getGeography() {
    return geography;
  }

  public Integer getDays() {
    return days;
  }

  public BigDecimal getGbs() {
    return gbs;
  }

  public Boolean getIsUnlimited() {
    return isUnlimited;
  }

  public String getPackageId() {
    return packageId;
  }
}
