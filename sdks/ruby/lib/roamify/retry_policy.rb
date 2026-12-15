# frozen_string_literal: true

# Hand-written (listed in .openapi-generator-ignore).
require "time"

module Roamify
  # The opt-in retry policy (see the +max_retries:+ option of Client).
  #
  # A 429 is refused before the endpoint runs, so it is retried for every method. A network error or a 500, 502, 503
  # or 504 is retried only for GET: a POST or PUT may already have created an order, a voucher batch or a policy. Use a
  # +referenceId+ to make an order safe to send again yourself.
  #
  # The wait is the answer's Retry-After (seconds or an HTTP date) when it sends one, else exponential backoff from
  # 500 ms (x2 per retry) with full jitter; both are capped at 30 seconds.
  class RetryPolicy
    BASE_DELAY = 0.5
    MAX_DELAY = 30.0
    RETRY_ANY_METHOD = [429].freeze
    RETRY_GET_ONLY = [500, 502, 503, 504].freeze

    # @return [Integer] retries after the first attempt (0 = one attempt)
    attr_reader :max_retries
    # Hooks, replaced in tests: +sleeper+ waits a number of seconds, +random+ returns a float in [0, 1),
    # +now+ returns the current Time.
    attr_accessor :sleeper, :random, :now

    def initialize(max_retries)
      @max_retries = max_retries
      @sleeper = ->(seconds) { sleep(seconds) }
      @random = -> { rand }
      @now = -> { Time.now }
    end

    # @param method [Symbol] :get, :post or :put
    # @param error [Roamify::Error]
    # @param retries [Integer] retries already made
    def retry?(method, error, retries)
      return false if retries >= max_retries
      return true if RETRY_ANY_METHOD.include?(error.status)
      return false unless method == :get

      error.status.nil? || RETRY_GET_ONLY.include?(error.status)
    end

    # Seconds to wait before retry +n+ (1-based).
    def delay(n, headers)
      after = retry_after(headers)
      return [after, MAX_DELAY].min if after

      ceiling = [BASE_DELAY * (2**(n - 1)), MAX_DELAY].min
      random.call * ceiling
    end

    # Retry-After as whole seconds or an HTTP date; nil when absent or invalid.
    def retry_after(headers)
      value = (headers || {})["retry-after"].to_s.strip
      return nil if value.empty?
      return [value.to_i, MAX_DELAY].min.to_f if value.match?(/\A\d+\z/)

      wait = Time.httpdate(value) - now.call
      wait.negative? ? 0.0 : wait
    rescue ArgumentError
      nil
    end
  end
end
