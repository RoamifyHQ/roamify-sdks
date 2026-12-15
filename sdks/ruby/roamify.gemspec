# frozen_string_literal: true

require_relative "lib/roamify/version"

Gem::Specification.new do |spec|
  spec.name = "roamify"
  spec.version = Roamify::VERSION
  spec.authors = ["Roamify"]
  spec.license = "MIT"
  spec.email = ["support@getroamify.com"]
  spec.summary = "Ruby client for the Roamify partner API (eSIMs, orders, vouchers, refunds, insurance, exchange rates)."
  spec.description = "Official Ruby SDK for the Roamify partner API. No runtime dependencies: it uses Net::HTTP " \
                     "from the standard library and models generated from the OpenAPI description."
  spec.homepage = "https://github.com/RoamifyHQ/roamify-sdks"
  spec.required_ruby_version = ">= 3.0"
  spec.metadata = {
    "homepage_uri" => spec.homepage,
    "source_code_uri" => "https://github.com/RoamifyHQ/roamify-sdks/tree/main/sdks/ruby",
    "changelog_uri" => "https://github.com/RoamifyHQ/roamify-sdks/blob/main/sdks/ruby/CHANGELOG.md",
    "documentation_uri" => "https://docs.getroamify.com",
    "rubygems_mfa_required" => "true"
  }
  spec.files = Dir["lib/**/*.rb"] + %w[README.md CHANGELOG.md LICENSE]
  spec.require_paths = ["lib"]
end
