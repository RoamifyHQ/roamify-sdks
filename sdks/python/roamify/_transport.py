"""HTTP layer under the generated ApiClient: timeouts, opt-in retries, error mapping.

It replaces the generated ``rest_client`` of ``roamify._generated.ApiClient`` (same ``request`` signature).
"""

from __future__ import annotations

import email.utils
import json
import random
import socket
import time
from typing import Any, Callable, Dict, Mapping, Optional

import urllib3

from ._errors import APIConnectionError, APITimeoutError, RoamifyError
from ._generated import rest

__all__ = ["Transport", "backoff_delay", "parse_retry_after"]

#: Statuses retried for GET only (never for POST/PUT: they could create a second order).
RETRY_GET_STATUSES = frozenset({500, 502, 503, 504})
BASE_DELAY = 0.5
MAX_DELAY = 30.0


def _sleep(seconds: float) -> None:
    time.sleep(seconds)


def backoff_delay(attempt: int, rand: Callable[[], float] = random.random) -> float:
    """Full-jitter exponential backoff: a random delay in [0, min(30 s, 0.5 s * 2**attempt))."""
    return rand() * min(MAX_DELAY, BASE_DELAY * (2**attempt))


def parse_retry_after(value: Optional[str], now: Optional[float] = None) -> Optional[float]:
    """Parses ``Retry-After`` (seconds or an HTTP date) into seconds, capped at 30 s; ``None`` when absent."""
    if value is None:
        return None
    v = value.strip()
    if not v:
        return None
    try:
        return max(0.0, min(MAX_DELAY, float(v)))
    except ValueError:
        pass
    try:
        when = email.utils.parsedate_to_datetime(v)
    except (TypeError, ValueError, IndexError):
        return None
    if when is None:
        return None
    current = time.time() if now is None else now
    return max(0.0, min(MAX_DELAY, when.timestamp() - current))


def _is_timeout(err: BaseException) -> bool:
    """Whether a failed attempt ran out of time (as opposed to another network error)."""
    if isinstance(err, urllib3.exceptions.MaxRetryError) and err.reason is not None:
        err = err.reason
    # urllib3 makes NewConnectionError (connection refused, DNS failure) a ConnectTimeoutError for
    # backwards compatibility: that is not a timeout.
    if isinstance(err, urllib3.exceptions.NewConnectionError):
        return False
    return isinstance(err, (urllib3.exceptions.TimeoutError, socket.timeout, TimeoutError))


class _Response:
    """What the generated ApiClient expects from urllib3 (status, reason, data, headers)."""

    def __init__(self, status: int, reason: Optional[str], data: bytes, headers: Mapping[str, str]) -> None:
        self.status = status
        self.reason = reason
        self.data = data
        self.headers = urllib3.HTTPHeaderDict(dict(headers.items()))


def _headers_of(resp: Any) -> Mapping[str, str]:
    headers = getattr(resp, "headers", None)
    return headers if headers is not None else {}


def _get_header(headers: Mapping[str, str], name: str) -> Optional[str]:
    getter = getattr(headers, "get", None)
    if getter is not None:
        value = getter(name)
        if value is not None:
            return value
    for k, v in headers.items():
        if str(k).lower() == name.lower():
            return v
    return None


class Transport:
    """Sends one call with the retry policy of the Roamify SDKs."""

    def __init__(self, http_client: Any, max_retries: int, timeout: float) -> None:
        self.http_client = http_client
        self.max_retries = max_retries
        self.timeout = timeout

    # Signature of roamify._generated.rest.RESTClientObject.request
    def request(
        self,
        method: str,
        url: str,
        headers: Optional[Dict[str, str]] = None,
        body: Any = None,
        post_params: Any = None,
        _request_timeout: Any = None,
    ) -> rest.RESTResponse:
        method = method.upper()
        headers = dict(headers or {})
        data: Optional[bytes] = None
        if body is not None:
            data = body if isinstance(body, (bytes, bytearray)) else json.dumps(body).encode("utf-8")
            headers.setdefault("Content-Type", "application/json")
        timeout = _request_timeout if _request_timeout is not None else self.timeout
        if isinstance(timeout, (int, float)):
            timeout = urllib3.Timeout(total=float(timeout))
        elif isinstance(timeout, tuple) and len(timeout) == 2:
            timeout = urllib3.Timeout(connect=timeout[0], read=timeout[1])

        attempt = 0
        while True:
            can_retry = attempt < self.max_retries
            try:
                resp = self.http_client.request(
                    method,
                    url,
                    body=data,
                    headers=headers,
                    timeout=timeout,
                    retries=False,
                    preload_content=True,
                )
            except Exception as err:  # network error or timeout: no answer arrived
                # Never retry a POST/PUT after a network error: the API may have acted on it.
                if can_retry and method == "GET":
                    _sleep(backoff_delay(attempt))
                    attempt += 1
                    continue
                error_cls = APITimeoutError if _is_timeout(err) else APIConnectionError
                raise error_cls(f"Network error: {err}") from err

            status = int(resp.status)
            resp_headers = _headers_of(resp)
            if can_retry and (status == 429 or (method == "GET" and status in RETRY_GET_STATUSES)):
                delay = parse_retry_after(_get_header(resp_headers, "Retry-After"))
                _sleep(backoff_delay(attempt) if delay is None else delay)
                attempt += 1
                continue

            payload = resp.data if resp.data is not None else b""
            if not 200 <= status <= 299:
                raise RoamifyError.from_response(status, getattr(resp, "reason", None), payload, resp_headers)
            result = rest.RESTResponse(_Response(status, getattr(resp, "reason", None), payload, resp_headers))
            result.read()
            return result
