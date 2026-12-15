import json
from pathlib import Path
from typing import Any, Dict, List, Optional, Union
from urllib.parse import urlsplit

import pytest

from roamify import Roamify

SPEC_DIR = Path(__file__).resolve().parents[3] / "spec"
FIXTURES = json.loads((Path(__file__).parent / "fixtures.json").read_text())


class FakeResponse:
    def __init__(self, status: int, body: Union[bytes, str, Any] = b"", headers=None, reason: Optional[str] = None):
        self.status = status
        self.reason = reason
        self.headers = {"Content-Type": "application/json", **(headers or {})}
        if isinstance(body, bytes):
            self.data = body
        elif isinstance(body, str):
            self.data = body.encode()
        else:
            self.data = json.dumps(body).encode()


def reply(status: int, body: Any = None, headers=None, reason=None) -> FakeResponse:
    return FakeResponse(status, {"status": "success"} if body is None else body, headers, reason)


class Call:
    def __init__(self, method: str, url: str, body: Optional[bytes], headers: Dict[str, str], timeout: Any):
        self.method = method
        self.url = url
        self.body = body
        self.headers = {k.lower(): v for k, v in headers.items()}
        self.timeout = timeout

    @property
    def path(self) -> str:
        return urlsplit(self.url).path

    def json(self) -> Any:
        return json.loads(self.body) if self.body is not None else None


class FakeHttp:
    """A stand-in for urllib3.PoolManager: records requests, answers from a queue (the last answer repeats)."""

    def __init__(self, *answers: Union[FakeResponse, BaseException]):
        self.answers: List[Union[FakeResponse, BaseException]] = list(answers) or [reply(200)]
        self.calls: List[Call] = []

    def request(self, method, url, body=None, headers=None, timeout=None, **_kw):
        self.calls.append(Call(method, url, body, headers or {}, timeout))
        answer = self.answers.pop(0) if len(self.answers) > 1 else self.answers[0]
        if isinstance(answer, BaseException):
            raise answer
        return answer

    def clear(self):
        pass


def make_client(http: FakeHttp, **kw) -> Roamify:
    kw.setdefault("api_key", "test_key")
    return Roamify(http_client=http, **kw)


@pytest.fixture
def no_sleep(monkeypatch):
    """Records retry delays instead of sleeping."""
    delays: List[float] = []

    def fake_sleep(seconds: float) -> None:
        delays.append(seconds)

    monkeypatch.setattr("roamify._transport._sleep", fake_sleep)
    return delays
