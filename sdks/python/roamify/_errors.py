"""The error types of the SDK: the base ``RoamifyError`` and its named subclasses."""

from __future__ import annotations

import json
from typing import Any, Dict, Mapping, Optional, Type

__all__ = [
    "RoamifyError",
    "BadRequestError",
    "AuthenticationError",
    "PermissionDeniedError",
    "NotFoundError",
    "ConflictError",
    "UnprocessableEntityError",
    "RateLimitError",
    "InternalServerError",
    "APIConnectionError",
    "APITimeoutError",
]


class RoamifyError(Exception):
    """Raised for every non-2xx answer, and for network errors and timeouts.

    The error actually raised is one of the named subclasses (``NotFoundError``, ``RateLimitError``,
    ``APIConnectionError``, ...) when one fits the status, so one case can be caught without reading
    ``status``. Every one of them is still a ``RoamifyError`` with the same attributes.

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
        return f"{type(self).__name__}(status={self.status!r}, code={self.code!r}, message={self.message!r})"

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
        error_cls = error_class_for(status, code, message) if cls is RoamifyError else cls
        return error_cls(message, status=status, code=code, body=body, headers=lower)


class BadRequestError(RoamifyError):
    """``400``."""


class AuthenticationError(RoamifyError):
    """``401``, and a ``404`` that means an unknown access token.

    That ``404`` has the ``code`` ``API_KEY_NOT_FOUND`` or a message containing "API key not found" (any case).
    """


class PermissionDeniedError(RoamifyError):
    """``403``."""


class NotFoundError(RoamifyError):
    """Any other ``404``."""


class ConflictError(RoamifyError):
    """``409``."""


class UnprocessableEntityError(RoamifyError):
    """``422``."""


class RateLimitError(RoamifyError):
    """``429``."""


class InternalServerError(RoamifyError):
    """``500`` and above."""


class APIConnectionError(RoamifyError):
    """No answer arrived (network error). ``status`` is ``None``; the original error is ``__cause__``."""


class APITimeoutError(APIConnectionError):
    """The request timed out. Also an ``APIConnectionError``."""


_BY_STATUS: Dict[int, Type[RoamifyError]] = {
    400: BadRequestError,
    401: AuthenticationError,
    403: PermissionDeniedError,
    404: NotFoundError,
    409: ConflictError,
    422: UnprocessableEntityError,
    429: RateLimitError,
}


def error_class_for(status: Optional[int], code: Optional[str], message: str) -> Type[RoamifyError]:
    """The class of the error for an HTTP answer with this status (the base class when no named error fits)."""
    if status is None:
        return RoamifyError
    if status == 404 and (code == "API_KEY_NOT_FOUND" or "api key not found" in (message or "").lower()):
        return AuthenticationError
    if status >= 500:
        return InternalServerError
    return _BY_STATUS.get(status, RoamifyError)
