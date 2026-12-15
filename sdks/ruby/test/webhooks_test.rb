# frozen_string_literal: true

require "test_helper"

class WebhooksTest < Minitest::Test
  SECRET = "whsec_test"
  BODY = '{"event":"esim.status","iccid":"8988000000000000001"}'
  SIGNATURE = "5fa1004138cd4f79a259cf7749eb89d4d61c923acf1de87133e21bbd4c209973"

  def verify(body, signature, secret)
    Roamify::Webhooks.verify_signature(body, signature, secret)
  end

  def test_header_name
    assert_equal "X-Roamify-Signature", Roamify::Webhooks::WEBHOOK_SIGNATURE_HEADER
    assert_equal "X-Roamify-Signature", Roamify::WEBHOOK_SIGNATURE_HEADER
  end

  def test_shared_vector
    assert verify(BODY, SIGNATURE, SECRET)
  end

  def test_uppercase_hex_and_whitespace
    assert verify(BODY, "  #{SIGNATURE.upcase}\n", SECRET)
  end

  def test_mismatch
    refute verify(BODY, "0#{SIGNATURE[1..]}", SECRET)
    refute verify(BODY, SIGNATURE, "whsec_other")
    refute verify(BODY, SIGNATURE[0, 62], SECRET)
  end

  def test_one_byte_body_change
    refute verify(BODY.sub("001\"", "002\""), SIGNATURE, SECRET)
  end

  def test_empty_or_missing_signature_or_secret
    refute verify(BODY, "", SECRET)
    refute verify(BODY, nil, SECRET)
    refute verify(BODY, SIGNATURE, "")
    refute verify(BODY, SIGNATURE, nil)
  end
end
