// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

import java.math.BigDecimal;

/** Query parameters of {@code esims().listTopUps(...)}: GET /api/esim/topup/packages. Required: iccid. */
public final class EsimsListTopUpsParams {
  private String iccid;
  private Integer days;
  private BigDecimal gbs;
  private Boolean isUnlimited;
  private String packageId;

  /** The ICCID of the eSIM. */
  public EsimsListTopUpsParams iccid(String iccid) {
    this.iccid = iccid;
    return this;
  }

  /** The number of days for which the eSIM package is valid. */
  public EsimsListTopUpsParams days(Integer days) {
    this.days = days;
    return this;
  }

  /** The amount of data in GB for which the eSIM package is valid. */
  public EsimsListTopUpsParams gbs(Number gbs) {
    this.gbs = gbs == null ? null : (gbs instanceof BigDecimal ? (BigDecimal) gbs : new BigDecimal(gbs.toString()));
    return this;
  }

  /** The flag to indicate if the eSIM package is unlimited. */
  public EsimsListTopUpsParams isUnlimited(Boolean isUnlimited) {
    this.isUnlimited = isUnlimited;
    return this;
  }

  /** The ID of the eSIM package. */
  public EsimsListTopUpsParams packageId(String packageId) {
    this.packageId = packageId;
    return this;
  }

  public String getIccid() {
    return iccid;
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
