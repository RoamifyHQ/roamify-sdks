// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.
package com.getroamify.sdk.resources;

import com.getroamify.sdk.RequestOptions;
import com.getroamify.sdk.Transport;
import com.getroamify.sdk.api.AffiliateApi;
import com.getroamify.sdk.model.AffiliatePackagesResponse;
import com.getroamify.sdk.params.AffiliateListLinksParams;

/** The {@code affiliate} resource of the Roamify client: 1 method. */
public final class AffiliateResource {
  private final Transport transport;
  private final AffiliateApi affiliateApi;

  /** Made by the Roamify client; use {@code roamify.affiliate()}. */
  public AffiliateResource(Transport transport) {
    this.transport = transport;
    this.affiliateApi = new AffiliateApi(transport.apiClient());
  }

  /** List packages with your affiliate referral links. GET /api/esim/{partnerSlug}/packages */
  public AffiliatePackagesResponse listLinks(String partnerSlug) {
    return listLinks(partnerSlug, null, null);
  }

  public AffiliatePackagesResponse listLinks(String partnerSlug, AffiliateListLinksParams params) {
    return listLinks(partnerSlug, params, null);
  }

  public AffiliatePackagesResponse listLinks(String partnerSlug, AffiliateListLinksParams params, RequestOptions options) {
    Transport.require(partnerSlug, "partnerSlug");
    AffiliateListLinksParams p = params == null ? new AffiliateListLinksParams() : params;
    return transport.call("getAffiliatePackages", options, null, () -> affiliateApi.getAffiliatePackages(partnerSlug, p.getCountryCode(), p.getCountry(), p.getCode(), p.getGeography(), p.getDays(), p.getGbs(), p.getIsUnlimited(), p.getPackageId()));
  }
}
