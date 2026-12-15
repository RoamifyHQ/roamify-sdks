# frozen_string_literal: true

# Hand-written (listed in .openapi-generator-ignore).
require "openssl"

module Roamify
  # Verifies the signature Roamify puts on webhooks.
  #
  #   raw = request.body.read
  #   ok = Roamify::Webhooks.verify_signature(raw, request.get_header("HTTP_X_ROAMIFY_SIGNATURE"), secret)
  module Webhooks
    # The header that carries a webhook's signature.
    WEBHOOK_SIGNATURE_HEADER = "X-Roamify-Signature"

    # Whether +signature+ is the hex HMAC-SHA256 of +raw_body+ with the webhook +secret+. Pass the body exactly as
    # received (not re-encoded JSON). The comparison is constant-time; the hex may be in either case and surrounding
    # whitespace is ignored. A nil or empty signature or secret gives false.
    #
    # @param raw_body [String]
    # @param signature [String, nil]
    # @param secret [String, nil]
    # @return [Boolean]
    def self.verify_signature(raw_body, signature, secret)
      return false if signature.nil? || secret.nil? || secret.to_s.empty?

      given = signature.to_s.strip.downcase
      return false if given.empty?

      expected = OpenSSL::HMAC.hexdigest("SHA256", secret.to_s, raw_body.to_s)
      return false unless given.bytesize == expected.bytesize

      OpenSSL.fixed_length_secure_compare(given, expected)
    end
  end

  WEBHOOK_SIGNATURE_HEADER = Webhooks::WEBHOOK_SIGNATURE_HEADER
end
