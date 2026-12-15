# frozen_string_literal: true

# Hand-written (listed in .openapi-generator-ignore): one resource class per key of spec/names.json and one method per
# operation, declared with +operation+. Requests go through Roamify::Client#request; answers are the generated models.
module Roamify
  module Resources
    # Base class of the resources. +operation+ defines one API method:
    #
    # * a path parameter is the first positional argument (URL-encoded);
    # * query parameters are keyword arguments, in snake_case or with the API's own names
    #   (+country_code:+ or +countryCode:+); nil values are not sent;
    # * a request body is one positional argument (the generated model or a Hash with the API's field names), or the
    #   keyword arguments themselves (+client.orders.create(items: [...], referenceId: "...")+);
    # * +request_options: { timeout: seconds }+ overrides the client's timeout for one call.
    class Resource
      def initialize(client)
        @client = client
      end

      # API name -> snake_case keyword ("pageSize" -> :page_size).
      def self.snake(name)
        name.gsub(/(?<=[a-z0-9])([A-Z])/) { "_#{Regexp.last_match(1)}" }.downcase.to_sym
      end

      # Declared operations, for introspection: { method_name => { verb:, path:, response:, query:, required:, body: } }.
      def self.operations
        @operations ||= {}
      end

      def self.operation(name, verb, path, response, query: [], required: [], body: nil)
        path_params = path.scan(/\{(\w+)\}/).flatten
        keywords = {}
        query.each do |api_name|
          keywords[api_name.to_sym] = api_name
          keywords[snake(api_name)] = api_name
        end
        operations[name] = { verb: verb, path: path, response: response, query: query, required: required,
                             body: body, path_params: path_params }
        resource = self

        define_method(name) do |*args, request_options: nil, **params|
          expected = path_params.size + (body ? 1 : 0)
          body_from_keywords = body && args.size == path_params.size && !params.empty?
          if args.size != expected && !body_from_keywords
            raise ArgumentError, "#{resource.name}##{name} takes #{expected} positional argument(s) " \
                                 "(#{(path_params + (body ? ['body'] : [])).join(', ')}), got #{args.size}"
          end

          url_path = path.dup
          path_params.each_with_index do |param, index|
            value = args[index]
            raise ArgumentError, "#{param} must not be empty" if value.nil? || value.to_s.empty?

            url_path = url_path.sub("{#{param}}", Resource.escape_path(value.to_s))
          end

          payload = nil
          query_values = {}
          if body
            payload = body_from_keywords ? params : args[path_params.size]
            raise ArgumentError, "#{resource.name}##{name} needs a request body" if payload.nil?
          else
            params.each do |key, value|
              api_name = keywords[key.to_sym] or
                raise ArgumentError, "unknown parameter #{key.inspect} for #{resource.name}##{name}; " \
                                     "known: #{query.map { |q| Resource.snake(q) }.join(', ')}"
              query_values[api_name] = value unless value.nil?
            end
            missing = required.reject { |api_name| query_values.key?(api_name) }
            unless missing.empty?
              raise ArgumentError, "#{resource.name}##{name} needs #{missing.map { |m| Resource.snake(m) }.join(', ')}"
            end
          end

          @client.request(verb, url_path, query: query_values, body: payload, response: response,
                                          request_options: request_options)
        end
      end

      # Percent-encodes one path segment (RFC 3986 unreserved characters stay as they are).
      def self.escape_path(value)
        value.b.gsub(/[^A-Za-z0-9\-._~]/) { |char| format("%%%02X", char.ord) }
      end
    end

    # client.health
    class Health < Resource
      # GET /api/health (getHealth): Check API health.
      operation :check, :get, "/api/health", :HealthResponse
    end

    # client.esims
    class Esims < Resource
      # GET /api/esim/countries (getEsimCountries): Get eSIM supported countries.
      operation :list_countries, :get, "/api/esim/countries", :EsimCountriesResponse, query: %w[geography]
      # GET /api/esim/packages (getEsimPackages): Get eSIM packages.
      operation :list_packages, :get, "/api/esim/packages", :EsimPackagesResponse, query: %w[page pageSize country countryCode code geography days gbs isUnlimited packageId]
      # GET /api/compatible-devices (getCompatibleDevices): Get eSIM compatible devices.
      operation :list_devices, :get, "/api/compatible-devices", :CompatibleDevicesResponse
      # POST /api/esim/apply (applyEsimProfile): Provision an eSIM profile.
      operation :provision, :post, "/api/esim/apply", :ApplyEsimProfileResponse, body: :ApplyEsimProfileRequest
      # GET /api/esim (getEsim): Get eSIM by ICCID or eSIM ID.
      operation :get, :get, "/api/esim", :EsimResponse, query: %w[iccid esimId]
      # GET /api/esims (listEsims): Get eSIMs list.
      operation :list, :get, "/api/esims", :EsimsResponse, query: %w[status limit referenceId]
      # GET /api/esim/usage (getEsimUsage): Get eSIM usage.
      operation :get_usage, :get, "/api/esim/usage", :EsimUsageResponse, query: %w[iccid], required: %w[iccid]
      # GET /api/esim/usage/details (getEsimUsageDetails): Get eSIM usage details.
      operation :get_usage_records, :get, "/api/esim/usage/details", :EsimUsageDetailsResponse, query: %w[iccid], required: %w[iccid]
      # GET /api/esim/topup/packages (getCompatibleTopUpPackages): Get eSIM compatible top-ups.
      operation :list_top_ups, :get, "/api/esim/topup/packages", :TopUpPackagesResponse, query: %w[iccid days gbs isUnlimited packageId], required: %w[iccid]
      # GET /api/esim/history (getEsimPackagesHistory): Get eSIM packages history.
      operation :list_package_history, :get, "/api/esim/history", :EsimPackagesHistoryResponse, query: %w[iccid], required: %w[iccid]
      # POST /api/esim/sms (sendEsimSms): Send SMS.
      operation :send_sms, :post, "/api/esim/sms", :SendEsimSmsResponse, body: :SendEsimSmsRequest
      # POST /api/esim/link (createEsimLink): Create a hosted installation guide link.
      operation :create_install_guide, :post, "/api/esim/link", :EsimLinkResponse, body: :CreateEsimLinkRequest
      # GET /api/esim/events (getEsimEvents): Get eSIM events.
      operation :list_events, :get, "/api/esim/events", :EsimEvents, query: %w[iccid esimId referenceId]
    end

    # client.orders
    class Orders < Resource
      # POST /api/esim/order (createEsimOrder): Create eSIM order.
      operation :create, :post, "/api/esim/order", :EsimOrderResponse, body: :CreateEsimOrderRequest
      # POST /api/esim/order/instant (createInstantEsimOrder): Create instant eSIM order.
      operation :create_instant, :post, "/api/esim/order/instant", :InstantEsimOrderResponse, body: :CreateEsimOrderRequest
      # POST /api/esim/order/topup (createTopUpOrder): Create top-up order.
      operation :top_up, :post, "/api/esim/order/topup", :EsimOrderResponse, body: :CreateTopUpOrderRequest
      # GET /api/esim/order (getEsimOrder): Get eSIM order.
      operation :get, :get, "/api/esim/order", :EsimOrderResponse, query: %w[orderId referenceId]
      # GET /api/esim/orders (listEsimOrders): Get eSIM orders.
      operation :list, :get, "/api/esim/orders", :EsimOrdersResponse, query: %w[status limit]
    end

    # client.balance
    class Balance < Resource
      # GET /api/balance (getBalance): Get account balance.
      operation :get, :get, "/api/balance", :BalanceResponse
    end

    # client.vouchers
    class Vouchers < Resource
      # POST /api/esim/vouchers (createVouchers): Create vouchers.
      operation :create, :post, "/api/esim/vouchers", :CreateVouchersResponse, body: :CreateVouchersRequest
      # GET /api/esim/vouchers (listVouchers): Get vouchers.
      operation :list, :get, "/api/esim/vouchers", :VouchersResponse, query: %w[referenceId status packageId limit]
      # GET /api/esim/voucher/{voucherId} (getVoucher): Get voucher.
      operation :get, :get, "/api/esim/voucher/{voucherId}", :VoucherResponse
      # GET /api/esim/voucher/code/{code} (getVoucherByCode): Get voucher by code.
      operation :get_by_code, :get, "/api/esim/voucher/code/{code}", :VoucherResponse
      # PUT /api/esim/voucher/{voucherId}/revoke (revokeVoucher): Revoke voucher.
      operation :revoke, :put, "/api/esim/voucher/{voucherId}/revoke", :RevokeVoucherResponse
    end

    # client.refunds
    class Refunds < Resource
      # POST /api/refund (createRefundRequest): Create a refund request.
      operation :create, :post, "/api/refund", :CreateRefundResponse, body: :CreateRefundRequest
      # POST /api/refund/bulk (createBulkRefundRequests): Create refund requests in bulk.
      operation :create_many, :post, "/api/refund/bulk", :BulkRefundResponse, body: :CreateBulkRefundRequest
      # GET /api/refund (getRefundRequest): Get a refund request.
      operation :get, :get, "/api/refund", :RefundRequestResponse, query: %w[refundId esimId iccid]
      # GET /api/refunds (listRefundRequests): List refund requests.
      operation :list, :get, "/api/refunds", :RefundRequestsResponse, query: %w[status iccid esimId limit cursor]
      # PUT /api/refund/{refundId}/cancel (cancelRefundRequest): Cancel a refund request.
      operation :cancel, :put, "/api/refund/{refundId}/cancel", :RefundRequestResponse
    end

    # client.insurance
    class Insurance < Resource
      # GET /api/insurance/countries (getInsuranceCountries): Get insurance countries.
      operation :list_countries, :get, "/api/insurance/countries", :InsuranceCountriesResponse, query: %w[geography]
      # GET /api/insurance/packages (getInsurancePackages): Get insurance packages.
      operation :list_packages, :get, "/api/insurance/packages", :InsurancePackagesResponse, query: %w[geography country countryCode packageId day]
      # GET /api/insurance/package (getInsurancePackage): Get a single insurance package.
      operation :get_package, :get, "/api/insurance/package", :InsurancePackageResponse, query: %w[packageId], required: %w[packageId]
      # POST /api/insurance/order (createInsuranceOrder): Create insurance order.
      operation :create_order, :post, "/api/insurance/order", :InsuranceOrderResponse, body: :CreateInsuranceOrderRequest
      # GET /api/insurance/order (getInsuranceOrder): Get insurance order.
      operation :get_order, :get, "/api/insurance/order", :InsuranceOrderResponse, query: %w[orderId referenceId]
      # GET /api/insurance/orders (listInsuranceOrders): Get insurance orders.
      operation :list_orders, :get, "/api/insurance/orders", :InsuranceOrdersResponse, query: %w[status limit]
      # POST /api/insurance/apply (applyInsurance): Issue a reserved insurance policy to a named traveller.
      operation :issue_policy, :post, "/api/insurance/apply", :InsurancePolicyResponse, body: :ApplyInsuranceRequest
      # GET /api/insurance/policy (getInsurancePolicy): Get insurance policy.
      operation :get_policy, :get, "/api/insurance/policy", :InsurancePolicyResponse, query: %w[policyId], required: %w[policyId]
      # GET /api/insurance/policies (listInsurancePolicies): Get insurance policies.
      operation :list_policies, :get, "/api/insurance/policies", :InsurancePoliciesResponse, query: %w[orderId status limit]
    end

    # client.rates
    class Rates < Resource
      # GET /api/currencies (getCurrencies): Get supported currencies.
      operation :list_currencies, :get, "/api/currencies", :CurrenciesResponse
      # GET /api/rates (getExchangeRates): Get exchange rates.
      operation :get, :get, "/api/rates", :ExchangeRatesResponse, query: %w[source target datetime from to interval]
    end

    # client.affiliate
    class Affiliate < Resource
      # GET /api/esim/{partnerSlug}/packages (getAffiliatePackages): List packages with your affiliate referral links.
      operation :list_links, :get, "/api/esim/{partnerSlug}/packages", :AffiliatePackagesResponse, query: %w[countryCode country code geography days gbs isUnlimited packageId]
    end
  end
end
