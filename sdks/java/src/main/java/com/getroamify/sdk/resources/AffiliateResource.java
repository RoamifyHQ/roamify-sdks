// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.
package com.getroamify.sdk.resources;

import com.getroamify.sdk.RequestOptions;
import com.getroamify.sdk.Transport;
import com.getroamify.sdk.api.AffiliateApi;
import com.getroamify.sdk.model.AffiliatePackagesResponse;
import com.getroamify.sdk.params.AffiliateListPackagesParams;

/** The {@code affiliate} resource of the Roamify client: 1 method. */
public final class AffiliateResource {
  private final Transport transport;
  private final AffiliateApi affiliateApi;

  /** Made by the Roamify client; use {@code roamify.affiliate()}. */
  public AffiliateResource(Transport transport) {
    this.transport = transport;
    this.affiliateApi = new AffiliateApi(transport.apiClient());
  }

  /** Get affiliate links. GET /api/esim/{partnerSlug}/packages */
  public AffiliatePackagesResponse listPackages(String partnerSlug) {
    return listPackages(partnerSlug, null, null);
  }

  public AffiliatePackagesResponse listPackages(String partnerSlug, AffiliateListPackagesParams params) {
    return listPackages(partnerSlug, params, null);
  }

  public AffiliatePackagesResponse listPackages(String partnerSlug, AffiliateListPackagesParams params, RequestOptions options) {
    Transport.require(partnerSlug, "partnerSlug");
    AffiliateListPackagesParams p = params == null ? new AffiliateListPackagesParams() : params;
    return transport.call("getAffiliatePackages", options, null, () -> affiliateApi.getAffiliatePackages(partnerSlug, p.getCountryCode(), p.getCountry(), p.getCode(), p.getGeography(), p.getDays(), p.getGbs(), p.getIsUnlimited(), p.getPackageId()));
  }
}
