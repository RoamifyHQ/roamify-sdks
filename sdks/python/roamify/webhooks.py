"""Webhook signature verification."""

from __future__ import annotations

import hashlib
import hmac
import re
from typing import Optional, Union

__all__ = ["Webhooks", "WEBHOOK_SIGNATURE_HEADER"]

#: Header that carries the webhook signature.
WEBHOOK_SIGNATURE_HEADER = "X-Roamify-Signature"

_HEX = re.compile(r"^[0-9a-f]+$")


class Webhooks:
    """Webhook helpers."""

    #: Header that carries the webhook signature: ``X-Roamify-Signature``.
    SIGNATURE_HEADER = WEBHOOK_SIGNATURE_HEADER

    @staticmethod
    def verify_signature(
        raw_body: Union[str, bytes, bytearray],
        signature: Optional[str],
        secret: Optional[str],
    ) -> bool:
        """Checks the ``X-Roamify-Signature`` header of a webhook.

        The signature is the hex HMAC-SHA256 of the raw request body, keyed with your webhook secret. Pass the
        body exactly as received (before any JSON parsing). The comparison is constant-time; hex case and
        surrounding whitespace are ignored. An empty or missing signature or secret returns ``False``.
        """
        if not isinstance(signature, str) or not isinstance(secret, str) or not secret:
            return False
        given = signature.strip().lower()
        if not given or not _HEX.match(given):
            return False
        body = raw_body.encode("utf-8") if isinstance(raw_body, str) else bytes(raw_body)
        expected = hmac.new(secret.encode("utf-8"), body, hashlib.sha256).hexdigest()
        return hmac.compare_digest(given, expected)
