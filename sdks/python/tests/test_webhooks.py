from roamify import WEBHOOK_SIGNATURE_HEADER, Webhooks

# Shared test vector (AGENTS.md): every Roamify SDK checks the same one.
SECRET = "whsec_test"
BODY = '{"event":"esim.status","iccid":"8988000000000000001"}'
SIGNATURE = "5fa1004138cd4f79a259cf7749eb89d4d61c923acf1de87133e21bbd4c209973"


def test_header_name():
    assert WEBHOOK_SIGNATURE_HEADER == "X-Roamify-Signature"
    assert Webhooks.SIGNATURE_HEADER == "X-Roamify-Signature"


def test_shared_vector_str_and_bytes():
    assert Webhooks.verify_signature(BODY, SIGNATURE, SECRET) is True
    assert Webhooks.verify_signature(BODY.encode(), SIGNATURE, SECRET) is True


def test_uppercase_hex_and_whitespace():
    assert Webhooks.verify_signature(BODY, SIGNATURE.upper(), SECRET) is True
    assert Webhooks.verify_signature(BODY, f"  {SIGNATURE}\n", SECRET) is True


def test_mismatch_wrong_secret_and_one_byte_change():
    assert Webhooks.verify_signature(BODY, "0" * 64, SECRET) is False
    assert Webhooks.verify_signature(BODY, SIGNATURE, "whsec_other") is False
    assert Webhooks.verify_signature(BODY.replace("0001", "0002"), SIGNATURE, SECRET) is False
    assert Webhooks.verify_signature(BODY + " ", SIGNATURE, SECRET) is False
    assert Webhooks.verify_signature(BODY, SIGNATURE[:63], SECRET) is False
    assert Webhooks.verify_signature(BODY, "zz" + SIGNATURE[2:], SECRET) is False


def test_empty_or_missing_signature_or_secret():
    for sig, secret in [("", SECRET), ("   ", SECRET), (None, SECRET), (SIGNATURE, ""), (SIGNATURE, None)]:
        assert Webhooks.verify_signature(BODY, sig, secret) is False
