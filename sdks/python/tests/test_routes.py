"""Every entry of spec/names.json must exist on the client and call the method and path of its operationId in
spec/openapi.json. A new operation in the spec fails this test until the client has its method."""

import inspect
import json
import re
from urllib.parse import parse_qsl, quote, urlsplit

import pytest

from tests.conftest import SPEC_DIR, FakeHttp, make_client, reply

NAMES = json.loads((SPEC_DIR / "names.json").read_text())["resources"]
SPEC = json.loads((SPEC_DIR / "openapi.json").read_text())

OPS = {}
for _path, _item in SPEC["paths"].items():
    for _method, _op in _item.items():
        if _method in ("get", "post", "put", "patch", "delete"):
            OPS[_op["operationId"]] = {
                "method": _method.upper(),
                "path": _path,
                "parameters": _op.get("parameters", []),
                "has_body": "requestBody" in _op,
            }

PATH_VALUE = "id with space/slash?"
STRING_VALUE = "a b&c=d"


def snake(name: str) -> str:
    return re.sub(r"(?<!^)(?=[A-Z])", "_", name).lower()


def kwarg(name: str) -> str:
    s = snake(name)
    return s + "_" if s in ("from",) else s


def sample(param):
    t = param.get("schema", {}).get("type")
    return {"integer": 7, "number": 1.5, "boolean": True}.get(t, STRING_VALUE)


def wire(value) -> str:
    return "true" if value is True else str(value)


CASES = [(r, m, op) for r, methods in NAMES.items() for m, op in methods.items()]


def test_covers_every_operation_once():
    assert len(CASES) == len(OPS)
    assert {op for _, _, op in CASES} == set(OPS)


def test_has_exactly_the_resources_and_methods_of_names_json():
    c = make_client(FakeHttp())
    for resource, methods in NAMES.items():
        obj = getattr(c, snake(resource))
        own = sorted(n for n, v in vars(type(obj)).items() if inspect.isfunction(v) and not n.startswith("_"))
        assert own == sorted(snake(m) for m in methods), resource
    resources = sorted(n for n, v in vars(c).items() if not n.startswith("_") and hasattr(v, "_client"))
    assert resources == sorted(snake(r) for r in NAMES)


@pytest.mark.parametrize("resource,method,operation_id", CASES, ids=[f"{r}.{m}" for r, m, _ in CASES])
def test_route(resource, method, operation_id):
    op = OPS.get(operation_id)
    assert op is not None, f"{operation_id} is not in openapi.json"
    http = FakeHttp(reply(200, {"status": "success"}))
    c = make_client(http, base_url="http://fake.test")
    fn = getattr(getattr(c, snake(resource), None), snake(method), None)
    assert callable(fn), f"{snake(resource)}.{snake(method)} is missing"

    path_params = [p for p in op["parameters"] if p["in"] == "path"]
    query_params = [p for p in op["parameters"] if p["in"] == "query"]
    args = [PATH_VALUE for _ in path_params]
    body = {"probe": "body", "n": 1}
    if op["has_body"]:
        args.append(body)
    kwargs = {kwarg(p["name"]): sample(p) for p in query_params}

    fn(*args, **kwargs)

    assert len(http.calls) == 1
    call = http.calls[0]
    assert call.method == op["method"]
    url = urlsplit(call.url)
    expected_path = op["path"]
    for p in path_params:
        expected_path = expected_path.replace("{" + p["name"] + "}", quote(PATH_VALUE, safe=""))
    assert f"{url.scheme}://{url.netloc}" == "http://fake.test"
    assert url.path == expected_path
    assert dict(parse_qsl(url.query)) == {p["name"]: wire(sample(p)) for p in query_params}
    if any(p.get("schema", {}).get("type", "string") == "string" for p in query_params):
        assert "=a%20b%26c%3Dd" in call.url  # percent-encoded, not form-encoded
    if path_params:
        assert "id%20with%20space%2Fslash%3F" in call.url
    if op["has_body"]:
        assert call.json() == body
    else:
        assert call.body is None
