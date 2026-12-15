// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

import java.math.BigDecimal;

/** Query parameters of {@code esims().listPackages(...)}: GET /api/esim/packages. All optional. */
public final class EsimsListPackagesParams {
  private Integer page;
  private Integer pageSize;
  private String country;
  private String countryCode;
  private String code;
  private String geography;
  private Integer days;
  private BigDecimal gbs;
  private Boolean isUnlimited;
  private String packageId;

  /** Page number to retrieve, starting at 1. */
  public EsimsListPackagesParams page(Integer page) {
    this.page = page;
    return this;
  }

  /** Destinations per page, from 1 to 250. Default 50. */
  public EsimsListPackagesParams pageSize(Integer pageSize) {
    this.pageSize = pageSize;
    return this;
  }

  /** Full country name filter. Use the `name` value from `GET /api/esim/countries`. */
  public EsimsListPackagesParams country(String country) {
    this.country = country;
    return this;
  }

  /** ISO country code filter. Use the `code` value from `GET /api/esim/countries`. */
  public EsimsListPackagesParams countryCode(String countryCode) {
    this.countryCode = countryCode;
    return this;
  }

  /** Only destinations whose network coverage (`signals[].code`) includes this country code, for example `FR`, so regional and global destinations that cover it are returned too. Accepted by the API; not in the guide. */
  public EsimsListPackagesParams code(String code) {
    this.code = code;
    return this;
  }

  /** The geography of the eSIM packages: `local`, `regional` or `global` packages. One of: local, regional, global. */
  public EsimsListPackagesParams geography(String geography) {
    this.geography = geography;
    return this;
  }

  /** The number of days for which the eSIM package is valid. */
  public EsimsListPackagesParams days(Integer days) {
    this.days = days;
    return this;
  }

  /** The amount of data in GB for which the eSIM package is valid. */
  public EsimsListPackagesParams gbs(Number gbs) {
    this.gbs = gbs == null ? null : (gbs instanceof BigDecimal ? (BigDecimal) gbs : new BigDecimal(gbs.toString()));
    return this;
  }

  /** The flag to indicate if the eSIM package is unlimited. */
  public EsimsListPackagesParams isUnlimited(Boolean isUnlimited) {
    this.isUnlimited = isUnlimited;
    return this;
  }

  /** The ID of the eSIM package. */
  public EsimsListPackagesParams packageId(String packageId) {
    this.packageId = packageId;
    return this;
  }

  public Integer getPage() {
    return page;
  }

  public Integer getPageSize() {
    return pageSize;
  }

  public String getCountry() {
    return country;
  }

  public String getCountryCode() {
    return countryCode;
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
