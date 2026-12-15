// Hand-written (see .openapi-generator-ignore). The entry point of the SDK.
package com.getroamify.sdk;

import com.getroamify.sdk.resources.HealthResource;
import com.getroamify.sdk.resources.EsimsResource;
import com.getroamify.sdk.resources.OrdersResource;
import com.getroamify.sdk.resources.BalanceResource;
import com.getroamify.sdk.resources.VouchersResource;
import com.getroamify.sdk.resources.RefundsResource;
import com.getroamify.sdk.resources.InsuranceResource;
import com.getroamify.sdk.resources.ExchangeRatesResource;
import com.getroamify.sdk.resources.AffiliateResource;
import java.net.http.HttpClient;
import java.time.Duration;
import java.util.Locale;

/**
 * The Roamify partner API client.
 *
 * <pre>{@code
 * Roamify roamify = Roamify.builder()
 *     .apiKey(System.getenv("ROAMIFY_API_KEY"))
 *     .environment(Roamify.Environment.DEVELOPMENT)
 *     .build();
 * EsimPackagesResponse packages = roamify.esims().listPackages(new EsimsListPackagesParams().countryCode("JP"));
 * }</pre>
 *
 * <p>Thread-safe: one client can serve the whole application.
 */
public final class Roamify {
  public static final String VERSION = "0.1.0";
  public static final String USER_AGENT = "roamify-java/" + VERSION;
  public static final Duration DEFAULT_TIMEOUT = Duration.ofSeconds(60);

  /** The two Roamify environments. An access token works only in the environment that issued it. */
  public enum Environment {
    PRODUCTION("https://api.getroamify.com"),
    DEVELOPMENT("https://api-dev.getroamify.com");

    private final String baseUrl;

    Environment(String baseUrl) {
      this.baseUrl = baseUrl;
    }

    public String baseUrl() {
      return baseUrl;
    }

    /** {@code "production"} or {@code "development"} (any case). */
    public static Environment fromString(String name) {
      if (name != null) {
        for (Environment e : values()) {
          if (e.name().equalsIgnoreCase(name.trim())) {
            return e;
          }
        }
      }
      throw new IllegalArgumentException("Unknown Roamify environment \"" + name
          + "\". Use production or development, or set baseUrl.");
    }
  }

  private final Transport transport;
  private final HealthResource health;
  private final EsimsResource esims;
  private final OrdersResource orders;
  private final BalanceResource balance;
  private final VouchersResource vouchers;
  private final RefundsResource refunds;
  private final InsuranceResource insurance;
  private final ExchangeRatesResource exchangeRates;
  private final AffiliateResource affiliate;

  /** A client for production with this access token. */
  public Roamify(String apiKey) {
    this(builder().apiKey(apiKey));
  }

  private Roamify(Builder b) {
    String apiKey = b.apiKey != null ? b.apiKey : System.getenv("ROAMIFY_API_KEY");
    if (apiKey == null || apiKey.trim().isEmpty()) {
      throw new IllegalArgumentException("Missing Roamify API key. Call Roamify.builder().apiKey(\"...\") or set the "
          + "ROAMIFY_API_KEY environment variable. The key is the Access Token from the Roamify Partner Portal (API Keys).");
    }
    String baseUrl = b.baseUrl != null ? b.baseUrl : b.environment.baseUrl();
    String lower = baseUrl.toLowerCase(Locale.ROOT);
    if (!lower.startsWith("http://") && !lower.startsWith("https://")) {
      throw new IllegalArgumentException("baseUrl must be an http(s) URL, for example https://api-dev.getroamify.com");
    }
    while (baseUrl.endsWith("/")) {
      baseUrl = baseUrl.substring(0, baseUrl.length() - 1);
    }
    this.transport = new Transport(apiKey, baseUrl, b.timeout, b.httpClient, b.maxRetries);
    this.health = new HealthResource(transport);
    this.esims = new EsimsResource(transport);
    this.orders = new OrdersResource(transport);
    this.balance = new BalanceResource(transport);
    this.vouchers = new VouchersResource(transport);
    this.refunds = new RefundsResource(transport);
    this.insurance = new InsuranceResource(transport);
    this.exchangeRates = new ExchangeRatesResource(transport);
    this.affiliate = new AffiliateResource(transport);
  }

  public static Builder builder() {
    return new Builder();
  }

  /** The base URL every call goes to. */
  public String baseUrl() {
    return transport.baseUrl();
  }

  /** The {@code health} resource: get. */
  public HealthResource health() {
    return health;
  }

  /** The {@code esims} resource: listCountries, listPackages, listCompatibleDevices, apply, get, list, getUsage, getUsageDetails, listTopUpPackages, listHistory, sendSms, createLink, listEvents. */
  public EsimsResource esims() {
    return esims;
  }

  /** The {@code orders} resource: create, createInstant, createTopUp, get, list. */
  public OrdersResource orders() {
    return orders;
  }

  /** The {@code balance} resource: get. */
  public BalanceResource balance() {
    return balance;
  }

  /** The {@code vouchers} resource: create, list, get, getByCode, revoke. */
  public VouchersResource vouchers() {
    return vouchers;
  }

  /** The {@code refunds} resource: create, createBulk, get, list, cancel. */
  public RefundsResource refunds() {
    return refunds;
  }

  /** The {@code insurance} resource: listCountries, listPackages, getPackage, createOrder, getOrder, listOrders, apply, getPolicy, listPolicies. */
  public InsuranceResource insurance() {
    return insurance;
  }

  /** The {@code exchangeRates} resource: listCurrencies, get. */
  public ExchangeRatesResource exchangeRates() {
    return exchangeRates;
  }

  /** The {@code affiliate} resource: listPackages. */
  public AffiliateResource affiliate() {
    return affiliate;
  }

  /** Options of {@link Roamify}. */
  public static final class Builder {
    private String apiKey;
    private Environment environment = Environment.PRODUCTION;
    private String baseUrl;
    private int maxRetries;
    private Duration timeout = DEFAULT_TIMEOUT;
    private HttpClient httpClient;

    private Builder() {}

    /** The Partner Portal access token. Default: the ROAMIFY_API_KEY environment variable. */
    public Builder apiKey(String apiKey) {
      this.apiKey = apiKey;
      return this;
    }

    /** {@link Environment#PRODUCTION} (default) or {@link Environment#DEVELOPMENT}. */
    public Builder environment(Environment environment) {
      if (environment == null) {
        throw new IllegalArgumentException("environment must not be null");
      }
      this.environment = environment;
      return this;
    }

    /** {@code "production"} or {@code "development"}; anything else is rejected. */
    public Builder environment(String environment) {
      return environment(Environment.fromString(environment));
    }

    /** Another base URL (a proxy or a mock server); wins over the environment. */
    public Builder baseUrl(String baseUrl) {
      this.baseUrl = baseUrl;
      return this;
    }

    /** Retries for 429 (every method) and for network errors and 5xx on GET. Default 0 (no retries). */
    public Builder maxRetries(int maxRetries) {
      if (maxRetries < 0) {
        throw new IllegalArgumentException("maxRetries must be 0 or more");
      }
      this.maxRetries = maxRetries;
      return this;
    }

    /** Per-request timeout. Default 60 seconds (instant orders can take a while). */
    public Builder timeout(Duration timeout) {
      if (timeout == null || timeout.isZero() || timeout.isNegative()) {
        throw new IllegalArgumentException("timeout must be above 0");
      }
      this.timeout = timeout;
      return this;
    }

    /** The java.net.http client to send with (proxies, tests). Default: a new one. */
    public Builder httpClient(HttpClient httpClient) {
      this.httpClient = httpClient;
      return this;
    }

    public Roamify build() {
      return new Roamify(this);
    }
  }
}
