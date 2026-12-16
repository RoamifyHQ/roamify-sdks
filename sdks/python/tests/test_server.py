"""End to end over urllib3 against a local HTTP server (never a Roamify host)."""

import json
import threading
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

import pytest

from roamify import APIConnectionError, APITimeoutError, NotFoundError, Roamify, RoamifyError

SEEN = []


class Handler(BaseHTTPRequestHandler):
    def log_message(self, *args):
        pass

    def _answer(self):
        length = int(self.headers.get("Content-Length") or 0)
        body = self.rfile.read(length) if length else b""
        SEEN.append({"method": self.command, "path": self.path, "headers": dict(self.headers), "body": body})
        if self.path == "/api/health":
            time.sleep(0.5)  # slower than the client's timeout in test_timeout_against_a_slow_server
        if self.path.startswith("/api/esim/voucher/"):
            status, payload = 404, {"message": "Voucher not found", "status": "failed"}
        else:
            status, payload = 200, {"status": "success", "data": {"balance": 120.5, "currency": "USD"}}
        data = json.dumps(payload).encode()
        try:
            self.send_response(status)
            self.send_header("Content-Type", "application/json")
            self.send_header("Content-Length", str(len(data)))
            self.end_headers()
            self.wfile.write(data)
        except (BrokenPipeError, ConnectionResetError):
            pass  # the client gave up (timeout test)

    do_GET = do_POST = do_PUT = _answer


@pytest.fixture(scope="module")
def base_url():
    server = ThreadingHTTPServer(("127.0.0.1", 0), Handler)
    thread = threading.Thread(target=server.serve_forever, daemon=True)
    thread.start()
    yield f"http://127.0.0.1:{server.server_address[1]}"
    server.shutdown()
    server.server_close()


def test_headers_and_decoding(base_url):
    with Roamify("test_key", base_url=base_url) as roamify:
        res = roamify.balance.get()
    assert res.data.balance == 120.5
    req = SEEN[-1]
    assert (req["method"], req["path"]) == ("GET", "/api/balance")
    assert req["headers"]["Authorization"] == "Bearer test_key"
    assert req["headers"]["User-Agent"] == "roamify-python/0.1.0"


def test_404_raises_roamify_error(base_url):
    roamify = Roamify("test_key", base_url=base_url)
    with pytest.raises(RoamifyError) as info:
        roamify.vouchers.get("v 1")
    assert (info.value.status, info.value.message) == (404, "Voucher not found")
    assert type(info.value) is NotFoundError
    assert SEEN[-1]["path"] == "/api/esim/voucher/v%201"


def test_network_error_against_a_closed_port():
    roamify = Roamify("test_key", base_url="http://127.0.0.1:9", timeout=2)
    with pytest.raises(RoamifyError) as info:
        roamify.balance.get()
    assert info.value.status is None
    assert info.value.__cause__ is not None
    assert type(info.value) is APIConnectionError


def test_timeout_against_a_slow_server(base_url):
    roamify = Roamify("test_key", base_url=base_url, timeout=0.1)
    with pytest.raises(APITimeoutError) as info:
        roamify.health.check()
    assert isinstance(info.value, APIConnectionError)
    assert info.value.status is None
    assert info.value.__cause__ is not None
