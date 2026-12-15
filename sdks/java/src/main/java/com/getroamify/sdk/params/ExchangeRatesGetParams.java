// Hand-written (see .openapi-generator-ignore). Query parameters of one call, with the API's own names.
package com.getroamify.sdk.params;

/** Query parameters of {@code exchangeRates().get(...)}: GET /api/rates. All optional. */
public final class ExchangeRatesGetParams {
  private String source;
  private String target;
  private String datetime;
  private String from;
  private String to;
  private String interval;

  /** The source currency code. Optional: leave it out to get every currency. A comma-separated list (`USD,CAD`) is accepted. */
  public ExchangeRatesGetParams source(String source) {
    this.source = source;
    return this;
  }

  /** The target currency code. Optional: leave it out to get every currency. A comma-separated list (`USD,CAD`) is accepted. */
  public ExchangeRatesGetParams target(String target) {
    this.target = target;
    return this;
  }

  /** The date and time for which you want the exchange rate, in ISO 8601 format. If not provided, the latest exchange rate is used. Do not combine with `from`, `to` or `interval`. ISO 8601 (for example `2023-01-01T00:00:00Z`) or Unix seconds. */
  public ExchangeRatesGetParams datetime(String datetime) {
    this.datetime = datetime;
    return this;
  }

  /** The start date for the historical data, in ISO 8601 format. ISO 8601 (for example `2023-01-01T00:00:00Z`) or Unix seconds. */
  public ExchangeRatesGetParams from(String from) {
    this.from = from;
    return this;
  }

  /** The end date for the historical data, in ISO 8601 format. ISO 8601 (for example `2023-01-01T00:00:00Z`) or Unix seconds. */
  public ExchangeRatesGetParams to(String to) {
    this.to = to;
    return this;
  }

  /** The interval for the historical data. Required when `from` or `to` is provided. One of: day, hour, minute. */
  public ExchangeRatesGetParams interval(String interval) {
    this.interval = interval;
    return this;
  }

  public String getSource() {
    return source;
  }

  public String getTarget() {
    return target;
  }

  public String getDatetime() {
    return datetime;
  }

  public String getFrom() {
    return from;
  }

  public String getTo() {
    return to;
  }

  public String getInterval() {
    return interval;
  }
}
