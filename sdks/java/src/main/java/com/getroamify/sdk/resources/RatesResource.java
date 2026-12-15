// Hand-written facade (see .openapi-generator-ignore). One method per entry of spec/names.json.
package com.getroamify.sdk.resources;

import com.getroamify.sdk.RequestOptions;
import com.getroamify.sdk.Transport;
import com.getroamify.sdk.api.ExchangeRatesApi;
import com.getroamify.sdk.model.CurrenciesResponse;
import com.getroamify.sdk.model.ExchangeRatesResponse;
import com.getroamify.sdk.params.RatesGetParams;

/** The {@code rates} resource of the Roamify client: 2 methods. */
public final class RatesResource {
  private final Transport transport;
  private final ExchangeRatesApi exchangeRatesApi;

  /** Made by the Roamify client; use {@code roamify.rates()}. */
  public RatesResource(Transport transport) {
    this.transport = transport;
    this.exchangeRatesApi = new ExchangeRatesApi(transport.apiClient());
  }

  /** Get supported currencies. GET /api/currencies */
  public CurrenciesResponse listCurrencies() {
    return listCurrencies(null);
  }

  public CurrenciesResponse listCurrencies(RequestOptions options) {
    return transport.call("getCurrencies", options, null, () -> exchangeRatesApi.getCurrencies());
  }

  /** Get exchange rates. GET /api/rates */
  public ExchangeRatesResponse get() {
    return get(null, null);
  }

  public ExchangeRatesResponse get(RatesGetParams params) {
    return get(params, null);
  }

  public ExchangeRatesResponse get(RatesGetParams params, RequestOptions options) {
    RatesGetParams p = params == null ? new RatesGetParams() : params;
    return transport.call("getExchangeRates", options, null, () -> exchangeRatesApi.getExchangeRates(p.getSource(), p.getTarget(), p.getDatetime(), p.getFrom(), p.getTo(), p.getInterval()));
  }
}
