# frozen_string_literal: true

# Hand-written (listed in .openapi-generator-ignore).
require "json"
require "uri"

module Roamify
  # The Roamify partner API client. Make one and share it.
  #
  #   client = Roamify::Client.new(api_key: ENV["ROAMIFY_API_KEY"], environment: :development)
  #   client.esims.list_packages(country_code: "JP").data.packages.each { |destination| puts destination.country_name }
  class Client
    # Base URLs of the two environments. An access token works only in the environment that issued it.
    ENVIRONMENTS = {
      production: "https://api.getroamify.com",
      development: "https://api-dev.getroamify.com"
    }.freeze
    # Read when no +api_key:+ is given.
    API_KEY_ENV = "ROAMIFY_API_KEY"
    # Per-request timeout in seconds when +timeout:+ is not given. Instant orders can take a while.
    DEFAULT_TIMEOUT = 60
    USER_AGENT = "roamify-ruby/#{VERSION}"

    REASONS = {
      400 => "Bad Request", 401 => "Unauthorized", 403 => "Forbidden", 404 => "Not Found", 409 => "Conflict",
      422 => "Unprocessable Entity", 429 => "Too Many Requests", 500 => "Internal Server Error",
      502 => "Bad Gateway", 503 => "Service Unavailable", 504 => "Gateway Timeout"
    }.freeze

    attr_reader :base_url, :timeout, :retry_policy, :transport,
                :health, :esims, :orders, :balance, :vouchers, :refunds, :insurance, :rates, :affiliate

    # @param api_key [String, nil] the Partner Portal access token; defaults to ENV["ROAMIFY_API_KEY"]
    # @param environment [Symbol, String] :production (default) or :development
    # @param base_url [String, nil] overrides the environment (a proxy or a mock server)
    # @param max_retries [Integer] retries after the first attempt; 0 (default) means none. See RetryPolicy.
    # @param timeout [Numeric, nil] per-request timeout in seconds (each attempt); nil for none
    # @param transport [#call, nil] sends the requests; defaults to Roamify::NetHttpTransport
    def initialize(api_key: nil, environment: :production, base_url: nil, max_retries: 0, timeout: DEFAULT_TIMEOUT,
                   transport: nil)
      api_key = ENV.fetch(API_KEY_ENV, nil) if api_key.nil? || api_key.to_s.empty?
      if api_key.nil? || api_key.to_s.strip.empty?
        raise ArgumentError, "Missing API key: pass Roamify::Client.new(api_key: \"...\") or set #{API_KEY_ENV}"
      end

      env = environment.to_s.downcase.to_sym
      unless ENVIRONMENTS.key?(env)
        raise ArgumentError, "Unknown environment #{environment.inspect}: use :production or :development, or base_url:"
      end
      unless max_retries.is_a?(Integer) && max_retries >= 0
        raise ArgumentError, "max_retries must be an Integer of 0 or more"
      end

      url = (base_url || ENVIRONMENTS[env]).to_s.sub(%r{/+\z}, "")
      raise ArgumentError, "base_url #{url.inspect} must start with http:// or https://" unless url.match?(%r{\Ahttps?://}i)

      @api_key = api_key.to_s
      @base_url = url
      @timeout = timeout
      @retry_policy = RetryPolicy.new(max_retries)
      @transport = transport || NetHttpTransport.new

      @health = Resources::Health.new(self)
      @esims = Resources::Esims.new(self)
      @orders = Resources::Orders.new(self)
      @balance = Resources::Balance.new(self)
      @vouchers = Resources::Vouchers.new(self)
      @refunds = Resources::Refunds.new(self)
      @insurance = Resources::Insurance.new(self)
      @rates = Resources::Rates.new(self)
      @affiliate = Resources::Affiliate.new(self)
    end

    def max_retries
      @retry_policy.max_retries
    end

    def inspect
      "#<#{self.class.name} base_url=#{@base_url.inspect} max_retries=#{max_retries}>"
    end

    # Sends one request and decodes the answer into the generated model named +response+.
    # Resources call it; it is public for operations this SDK does not wrap yet.
    #
    # @return [Object] an instance of Roamify::<response>
    # @raise [Roamify::Error]
    def request(verb, path, query: {}, body: nil, response: nil, request_options: nil)
      url = @base_url + path
      url += "?#{URI.encode_www_form(query.map { |k, v| [k, format_query(v)] })}" unless query.nil? || query.empty?
      headers = {
        "Authorization" => "Bearer #{@api_key}",
        "User-Agent" => USER_AGENT,
        "Accept" => "application/json"
      }
      payload = nil
      unless body.nil?
        headers["Content-Type"] = "application/json"
        payload = JSON.generate(body.respond_to?(:to_hash) ? body.to_hash : body)
      end
      timeout = (request_options || {}).fetch(:timeout, @timeout)
      http_request = Request.new(method: verb, url: url, headers: headers, body: payload, timeout: timeout)

      retries = 0
      loop do
        error = nil
        begin
          answer = send_once(http_request)
          return decode(answer, response) if answer.status.between?(200, 299)

          error = error_from(answer)
        rescue Error => e
          error = e
        end
        raise error unless @retry_policy.retry?(verb, error, retries)

        retries += 1
        @retry_policy.sleeper.call(@retry_policy.delay(retries, error.headers))
      end
    end

    private

    def send_once(http_request)
      @transport.call(http_request)
    rescue StandardError => e
      # Raised inside the rescue, so the Roamify::Error's #cause is the original exception.
      raise Error.class_for_exception(e).new("#{e.class}: #{e.message}", status: nil)
    end

    def normalize_headers(headers)
      (headers || {}).each_with_object({}) { |(name, value), out| out[name.to_s.downcase] = value }
    end

    def format_query(value)
      case value
      when Time, DateTime then value.iso8601
      when Date then value.strftime("%Y-%m-%d")
      else value.to_s
      end
    end

    def parse_body(text)
      return nil if text.nil? || text.strip.empty?

      JSON.parse(text)
    rescue JSON::ParserError
      text
    end

    def decode(answer, response)
      parsed = parse_body(answer.body)
      return parsed if response.nil?

      parsed = {} if parsed.nil?
      unless parsed.is_a?(Hash)
        raise Error.new("could not decode the response: expected a JSON object", status: answer.status, body: parsed,
                                                                                    headers: normalize_headers(answer.headers))
      end
      begin
        Roamify.const_get(response).build_from_hash(parsed)
      rescue StandardError => e
        raise Error.new("could not decode the response: #{e.message}", status: answer.status, body: parsed,
                                                                         headers: normalize_headers(answer.headers))
      end
    end

    def error_from(answer)
      body = parse_body(answer.body)
      message = nil
      code = nil
      if body.is_a?(Hash)
        message = body["message"] if body["message"].is_a?(String) && !body["message"].empty?
        message ||= body["error"] if body["error"].is_a?(String) && !body["error"].empty?
        code = body["code"].to_s unless body["code"].nil?
      end
      message ||= answer.reason unless answer.reason.nil? || answer.reason.to_s.empty?
      message ||= REASONS.fetch(answer.status, "HTTP #{answer.status}")
      Error.class_for(answer.status, code: code, message: message)
           .new(message, status: answer.status, code: code, body: body, headers: normalize_headers(answer.headers))
    end
  end
end
