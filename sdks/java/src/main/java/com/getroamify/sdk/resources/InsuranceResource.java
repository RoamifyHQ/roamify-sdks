// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.
package com.getroamify.sdk.resources;

import com.getroamify.sdk.RequestOptions;
import com.getroamify.sdk.Transport;
import com.getroamify.sdk.api.InsuranceApi;
import com.getroamify.sdk.model.ApplyInsuranceRequest;
import com.getroamify.sdk.model.CreateInsuranceOrderRequest;
import com.getroamify.sdk.model.InsuranceCountriesResponse;
import com.getroamify.sdk.model.InsuranceOrderResponse;
import com.getroamify.sdk.model.InsuranceOrdersResponse;
import com.getroamify.sdk.model.InsurancePackageResponse;
import com.getroamify.sdk.model.InsurancePackagesResponse;
import com.getroamify.sdk.model.InsurancePoliciesResponse;
import com.getroamify.sdk.model.InsurancePolicyResponse;
import com.getroamify.sdk.params.InsuranceGetOrderParams;
import com.getroamify.sdk.params.InsuranceGetPackageParams;
import com.getroamify.sdk.params.InsuranceGetPolicyParams;
import com.getroamify.sdk.params.InsuranceListCountriesParams;
import com.getroamify.sdk.params.InsuranceListOrdersParams;
import com.getroamify.sdk.params.InsuranceListPackagesParams;
import com.getroamify.sdk.params.InsuranceListPoliciesParams;
import java.util.Map;

/** The {@code insurance} resource of the Roamify client: 9 methods. */
public final class InsuranceResource {
  private final Transport transport;
  private final InsuranceApi insuranceApi;

  /** Made by the Roamify client; use {@code roamify.insurance()}. */
  public InsuranceResource(Transport transport) {
    this.transport = transport;
    this.insuranceApi = new InsuranceApi(transport.apiClient());
  }

  /** Get insurance countries. GET /api/insurance/countries */
  public InsuranceCountriesResponse listCountries() {
    return listCountries(null, null);
  }

  public InsuranceCountriesResponse listCountries(InsuranceListCountriesParams params) {
    return listCountries(params, null);
  }

  public InsuranceCountriesResponse listCountries(InsuranceListCountriesParams params, RequestOptions options) {
    InsuranceListCountriesParams p = params == null ? new InsuranceListCountriesParams() : params;
    return transport.call("getInsuranceCountries", options, null, () -> insuranceApi.getInsuranceCountries(p.getGeography()));
  }

  /** Get insurance packages. GET /api/insurance/packages */
  public InsurancePackagesResponse listPackages() {
    return listPackages(null, null);
  }

  public InsurancePackagesResponse listPackages(InsuranceListPackagesParams params) {
    return listPackages(params, null);
  }

  public InsurancePackagesResponse listPackages(InsuranceListPackagesParams params, RequestOptions options) {
    InsuranceListPackagesParams p = params == null ? new InsuranceListPackagesParams() : params;
    return transport.call("getInsurancePackages", options, null, () -> insuranceApi.getInsurancePackages(p.getGeography(), p.getCountry(), p.getCountryCode(), p.getPackageId(), p.getDay()));
  }

  /** Get a single insurance package. GET /api/insurance/package */
  public InsurancePackageResponse getPackage(InsuranceGetPackageParams params) {
    return getPackage(params, null);
  }

  public InsurancePackageResponse getPackage(InsuranceGetPackageParams params, RequestOptions options) {
    Transport.require(params, "params");
    InsuranceGetPackageParams p = params;
    Transport.require(p.getPackageId(), "params.packageId");
    return transport.call("getInsurancePackage", options, null, () -> insuranceApi.getInsurancePackage(p.getPackageId()));
  }

  /** Create insurance order. POST /api/insurance/order */
  public InsuranceOrderResponse createOrder(CreateInsuranceOrderRequest body) {
    return createOrder(body, null);
  }

  public InsuranceOrderResponse createOrder(CreateInsuranceOrderRequest body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createInsuranceOrder", options, null, () -> insuranceApi.createInsuranceOrder(body));
  }

  public InsuranceOrderResponse createOrder(Map<String, ?> body) {
    return createOrder(body, null);
  }

  public InsuranceOrderResponse createOrder(Map<String, ?> body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("createInsuranceOrder", options, body, () -> insuranceApi.createInsuranceOrder(new CreateInsuranceOrderRequest()));
  }

  /** Get insurance order. GET /api/insurance/order */
  public InsuranceOrderResponse getOrder() {
    return getOrder(null, null);
  }

  public InsuranceOrderResponse getOrder(InsuranceGetOrderParams params) {
    return getOrder(params, null);
  }

  public InsuranceOrderResponse getOrder(InsuranceGetOrderParams params, RequestOptions options) {
    InsuranceGetOrderParams p = params == null ? new InsuranceGetOrderParams() : params;
    return transport.call("getInsuranceOrder", options, null, () -> insuranceApi.getInsuranceOrder(p.getOrderId(), p.getReferenceId()));
  }

  /** Get insurance orders. GET /api/insurance/orders */
  public InsuranceOrdersResponse listOrders() {
    return listOrders(null, null);
  }

  public InsuranceOrdersResponse listOrders(InsuranceListOrdersParams params) {
    return listOrders(params, null);
  }

  public InsuranceOrdersResponse listOrders(InsuranceListOrdersParams params, RequestOptions options) {
    InsuranceListOrdersParams p = params == null ? new InsuranceListOrdersParams() : params;
    return transport.call("listInsuranceOrders", options, null, () -> insuranceApi.listInsuranceOrders(p.getStatus(), p.getLimit()));
  }

  /** Issue a reserved insurance policy to a named traveller. POST /api/insurance/apply */
  public InsurancePolicyResponse issuePolicy(ApplyInsuranceRequest body) {
    return issuePolicy(body, null);
  }

  public InsurancePolicyResponse issuePolicy(ApplyInsuranceRequest body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("applyInsurance", options, null, () -> insuranceApi.applyInsurance(body));
  }

  public InsurancePolicyResponse issuePolicy(Map<String, ?> body) {
    return issuePolicy(body, null);
  }

  public InsurancePolicyResponse issuePolicy(Map<String, ?> body, RequestOptions options) {
    Transport.require(body, "body");
    return transport.call("applyInsurance", options, body, () -> insuranceApi.applyInsurance(new ApplyInsuranceRequest()));
  }

  /** Get insurance policy. GET /api/insurance/policy */
  public InsurancePolicyResponse getPolicy(InsuranceGetPolicyParams params) {
    return getPolicy(params, null);
  }

  public InsurancePolicyResponse getPolicy(InsuranceGetPolicyParams params, RequestOptions options) {
    Transport.require(params, "params");
    InsuranceGetPolicyParams p = params;
    Transport.require(p.getPolicyId(), "params.policyId");
    return transport.call("getInsurancePolicy", options, null, () -> insuranceApi.getInsurancePolicy(p.getPolicyId()));
  }

  /** Get insurance policies. GET /api/insurance/policies */
  public InsurancePoliciesResponse listPolicies() {
    return listPolicies(null, null);
  }

  public InsurancePoliciesResponse listPolicies(InsuranceListPoliciesParams params) {
    return listPolicies(params, null);
  }

  public InsurancePoliciesResponse listPolicies(InsuranceListPoliciesParams params, RequestOptions options) {
    InsuranceListPoliciesParams p = params == null ? new InsuranceListPoliciesParams() : params;
    return transport.call("listInsurancePolicies", options, null, () -> insuranceApi.listInsurancePolicies(p.getOrderId(), p.getStatus(), p.getLimit()));
  }
}
