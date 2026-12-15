// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.
package com.getroamify.sdk.resources;

import com.getroamify.sdk.RequestOptions;
import com.getroamify.sdk.Transport;
import com.getroamify.sdk.api.ESimCatalogApi;
import com.getroamify.sdk.api.ESimsApi;
import com.getroamify.sdk.model.ApplyEsimProfileRequest;
import com.getroamify.sdk.model.ApplyEsimProfileResponse;
import com.getroamify.sdk.model.CompatibleDevicesResponse;
import com.getroamify.sdk.model.CreateEsimLinkRequest;
import com.getroamify.sdk.model.EsimCountriesResponse;
import com.getroamify.sdk.model.EsimEvents;
import com.getroamify.sdk.model.EsimLinkResponse;
import com.getroamify.sdk.model.EsimPackagesHistoryResponse;
import com.getroamify.sdk.model.EsimPackagesResponse;
import com.getroamify.sdk.model.EsimResponse;
import com.getroamify.sdk.model.EsimUsageDetailsResponse;
import com.getroamify.sdk.model.EsimUsageResponse;
import com.getroamify.sdk.model.EsimsResponse;
import com.getroamify.sdk.model.SendEsimSmsRequest;
import com.getroamify.sdk.model.SendEsimSmsResponse;
import com.getroamify.sdk.model.TopUpPackagesResponse;
import com.getroamify.sdk.params.EsimsGetParams;
import com.getroamify.sdk.params.EsimsGetUsageRecordsParams;
import com.getroamify.sdk.params.EsimsGetUsageParams;
import com.getroamify.sdk.params.EsimsListCountriesParams;
import com.getroamify.sdk.params.EsimsListEventsParams;
import com.getroamify.sdk.params.EsimsListPackageHistoryParams;
import com.getroamify.sdk.params.EsimsListPackagesParams;
import com.getroamify.sdk.params.EsimsListParams;
import com.getroamify.sdk.params.EsimsListTopUpsParams;
import java.util.Map;

/** The {@code esims} resource of the Roamify client: 13 methods. */
public final class EsimsResource {
  private final Transport transport;
  private final ESimCatalogApi eSimCatalogApi;
  private final ESimsApi eSimsApi;

  /** Made by the Roamify client; use {@code roamify.esims()}. */
  public EsimsResource(Transport transport) {
    this.transport = transport;
    this.eSimCatalogApi = new ESimCatalogApi(transport.apiClient());
    this.eSimsApi = new ESimsApi(transport.apiClient());
  }

  /** Get eSIM supported countries. GET /api/esim/countries */
  public EsimCountriesResponse listCountries() {
    return listCountries(null, null);
  }

  public EsimCountriesResponse listCountries(EsimsListCountriesParams params) {
    return listCountries(params, null);
  }

  public EsimCountriesResponse listCountries(EsimsListCountriesParams params, RequestOptions options) {
    EsimsListCountriesParams p = params == null ? new EsimsListCountriesParams() : params;
    return transport.call("getEsimCountries", options, null, () -> eSimCatalogApi.getEsimCountries(p.getGeography()));
  }

  /** Get eSIM packages. GET /api/esim/packages */
  public EsimPackagesResponse listPackages() {
    return listPackages(null, null);
  }

  public EsimPackagesResponse listPackages(EsimsListPackagesParams params) {
    return listPackages(params, null);
  }

  public EsimPackagesResponse listPackages(EsimsListPackagesParams params, RequestOptions options) {
    EsimsListPackagesParams p = params == null ? new EsimsListPackagesParams() : params;
    return transport.call("getEsimPackages", options, null, () -> eSimCatalogApi.getEsimPackages(p.getPage(), p.getPageSize(), p.getCountry(), p.getCountryCode(), p.getCode(), p.getGeography(), p.getDays(), p.getGbs(), p.getIsUnlimited(), p.getPackageId()));
  }

  /** Get eSIM compatible devices. GET /api/compatible-devices */
  public CompatibleDevicesResponse listDevices() {
    return listDevices(null);
  }

  public CompatibleDevicesResponse listDevices(RequestOptions options) {
    return transport.call("getCompatibleDevices", options, null, () -> eSimCatalogApi.getCompatibleDevices());
  }

  /** Provision an eSIM profile. POST /api/esim/apply */
  public ApplyEsimProfileResponse provision(ApplyEsimProfileRequest body) {
    return provision(body, null);
  }

  public ApplyEsimProfileResponse provision(ApplyEsimProfileRequest body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("applyEsimProfile", options, null, () -> eSimsApi.applyEsimProfile(body));
  }

  public ApplyEsimProfileResponse provision(Map<String, ?> body) {
    return provision(body, null);
  }

  public ApplyEsimProfileResponse provision(Map<String, ?> body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("applyEsimProfile", options, body, () -> eSimsApi.applyEsimProfile(new ApplyEsimProfileRequest()));
  }

  /** Get eSIM by ICCID or eSIM ID. GET /api/esim */
  public EsimResponse get() {
    return get(null, null);
  }

  public EsimResponse get(EsimsGetParams params) {
    return get(params, null);
  }

  public EsimResponse get(EsimsGetParams params, RequestOptions options) {
    EsimsGetParams p = params == null ? new EsimsGetParams() : params;
    return transport.call("getEsim", options, null, () -> eSimsApi.getEsim(p.getIccid(), p.getEsimId()));
  }

  /** Get eSIMs list. GET /api/esims */
  public EsimsResponse list() {
    return list(null, null);
  }

  public EsimsResponse list(EsimsListParams params) {
    return list(params, null);
  }

  public EsimsResponse list(EsimsListParams params, RequestOptions options) {
    EsimsListParams p = params == null ? new EsimsListParams() : params;
    return transport.call("listEsims", options, null, () -> eSimsApi.listEsims(p.getStatus(), p.getLimit(), p.getReferenceId()));
  }

  /** Get eSIM usage. GET /api/esim/usage */
  public EsimUsageResponse getUsage(EsimsGetUsageParams params) {
    return getUsage(params, null);
  }

  public EsimUsageResponse getUsage(EsimsGetUsageParams params, RequestOptions options) {
    Transport.require(params, "params");
    EsimsGetUsageParams p = params;
    Transport.require(p.getIccid(), "params.iccid");
    return transport.call("getEsimUsage", options, null, () -> eSimsApi.getEsimUsage(p.getIccid()));
  }

  /** Get eSIM usage details. GET /api/esim/usage/details */
  public EsimUsageDetailsResponse getUsageRecords(EsimsGetUsageRecordsParams params) {
    return getUsageRecords(params, null);
  }

  public EsimUsageDetailsResponse getUsageRecords(EsimsGetUsageRecordsParams params, RequestOptions options) {
    Transport.require(params, "params");
    EsimsGetUsageRecordsParams p = params;
    Transport.require(p.getIccid(), "params.iccid");
    return transport.call("getEsimUsageDetails", options, null, () -> eSimsApi.getEsimUsageDetails(p.getIccid()));
  }

  /** Get eSIM compatible top-ups. GET /api/esim/topup/packages */
  public TopUpPackagesResponse listTopUps(EsimsListTopUpsParams params) {
    return listTopUps(params, null);
  }

  public TopUpPackagesResponse listTopUps(EsimsListTopUpsParams params, RequestOptions options) {
    Transport.require(params, "params");
    EsimsListTopUpsParams p = params;
    Transport.require(p.getIccid(), "params.iccid");
    return transport.call("getCompatibleTopUpPackages", options, null, () -> eSimsApi.getCompatibleTopUpPackages(p.getIccid(), p.getDays(), p.getGbs(), p.getIsUnlimited(), p.getPackageId()));
  }

  /** Get eSIM packages history. GET /api/esim/history */
  public EsimPackagesHistoryResponse listPackageHistory(EsimsListPackageHistoryParams params) {
    return listPackageHistory(params, null);
  }

  public EsimPackagesHistoryResponse listPackageHistory(EsimsListPackageHistoryParams params, RequestOptions options) {
    Transport.require(params, "params");
    EsimsListPackageHistoryParams p = params;
    Transport.require(p.getIccid(), "params.iccid");
    return transport.call("getEsimPackagesHistory", options, null, () -> eSimsApi.getEsimPackagesHistory(p.getIccid()));
  }

  /** Send SMS. POST /api/esim/sms */
  public SendEsimSmsResponse sendSms(SendEsimSmsRequest body) {
    return sendSms(body, null);
  }

  public SendEsimSmsResponse sendSms(SendEsimSmsRequest body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("sendEsimSms", options, null, () -> eSimsApi.sendEsimSms(body));
  }

  public SendEsimSmsResponse sendSms(Map<String, ?> body) {
    return sendSms(body, null);
  }

  public SendEsimSmsResponse sendSms(Map<String, ?> body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("sendEsimSms", options, body, () -> eSimsApi.sendEsimSms(new SendEsimSmsRequest()));
  }

  /** Create a hosted installation guide link. POST /api/esim/link */
  public EsimLinkResponse createInstallGuide(CreateEsimLinkRequest body) {
    return createInstallGuide(body, null);
  }

  public EsimLinkResponse createInstallGuide(CreateEsimLinkRequest body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createEsimLink", options, null, () -> eSimsApi.createEsimLink(body));
  }

  public EsimLinkResponse createInstallGuide(Map<String, ?> body) {
    return createInstallGuide(body, null);
  }

  public EsimLinkResponse createInstallGuide(Map<String, ?> body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createEsimLink", options, body, () -> eSimsApi.createEsimLink(new CreateEsimLinkRequest()));
  }

  /** Get eSIM events. GET /api/esim/events */
  public EsimEvents listEvents() {
    return listEvents(null, null);
  }

  public EsimEvents listEvents(EsimsListEventsParams params) {
    return listEvents(params, null);
  }

  public EsimEvents listEvents(EsimsListEventsParams params, RequestOptions options) {
    EsimsListEventsParams p = params == null ? new EsimsListEventsParams() : params;
    return transport.call("getEsimEvents", options, null, () -> eSimsApi.getEsimEvents(p.getIccid(), p.getEsimId(), p.getReferenceId()));
  }
}
