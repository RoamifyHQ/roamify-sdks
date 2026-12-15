"""The one error type of the SDK."""

from __future__ import annotations

import json
from typing import Any, Mapping, Optional

__all__ = ["RoamifyError"]


class RoamifyError(Exception):
    """Raised for every non-2xx answer, and for network errors and timeouts.

    Attributes:
        status: the HTTP status, or ``None`` when no answer arrived (network error, timeout; the original
            error is ``__cause__``, also available as ``cause``).
        message: the API's ``message``, else its ``error``, else the HTTP reason.
        code: the API's machine-readable ``code`` when it sends one (the refund endpoints do, for example
            ``REFUND_NOT_ELIGIBLE``), else ``None``.
        body: the parsed JSON error body, or the raw text when it is not JSON. The instant order's ``400``
            carries ``recovery`` here.
        headers: the response headers (lower-case names), or ``None``.
    """

    def __init__(
        self,
        message: str,
        *,
        status: Optional[int] = None,
        code: Optional[str] = None,
        body: Any = None,
        headers: Optional[Mapping[str, str]] = None,
    ) -> None:
        super().__init__(message)
        self.message = message
        self.status = status
        self.code = code
        self.body = body
        self.headers = dict(headers) if headers is not None else None

    @property
    def cause(self) -> Optional[BaseException]:
        """The original error of a network error (same as ``__cause__``)."""
        return self.__cause__

    def __str__(self) -> str:
        if self.status is None:
            return self.message
        if self.code:
            return f"{self.status} {self.code}: {self.message}"
        return f"{self.status}: {self.message}"

    def __repr__(self) -> str:
        return f"RoamifyError(status={self.status!r}, code={self.code!r}, message={self.message!r})"

    @classmethod
    def from_response(
        cls, status: int, reason: Optional[str], data: bytes, headers: Mapping[str, str]
    ) -> "RoamifyError":
        """Builds the error for an HTTP answer that is not 2xx."""
        text = data.decode("utf-8", errors="replace") if data else ""
        body: Any = text if text else None
        if text:
            try:
                body = json.loads(text)
            except ValueError:
                pass
        message: Optional[str] = None
        code: Optional[str] = None
        if isinstance(body, dict):
            if isinstance(body.get("message"), str) and body["message"]:
                message = body["message"]
            elif isinstance(body.get("error"), str) and body["error"]:
                message = body["error"]
            if isinstance(body.get("code"), str):
                code = body["code"]
        if message is None:
            message = reason or f"HTTP {status}"
        lower = {str(k).lower(): str(v) for k, v in headers.items()}
        return cls(message, status=status, code=code, body=body, headers=lower)
