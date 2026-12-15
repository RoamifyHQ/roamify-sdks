#!/usr/bin/env python3
"""Build the corrected Roamify partner API spec (OpenAPI 3.0.3).

Reads spec/openapi.source.json (a copy of public/openapi.json from RoamifyHQ/roamify-docs),
applies the fixes found by comparing it with the API implementation and the guide pages,
converts 3.1-only constructs, and writes spec/openapi.json, the input of every SDK generator.
See spec/CHANGES.md.

Usage: python3 scripts/build_spec.py
"""
import copy
import json

import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, "spec", "openapi.source.json")
OUT = os.path.join(ROOT, "spec", "openapi.json")

spec = json.load(open(SRC))
S = spec["components"]["schemas"]
P = spec["paths"]


def ref(name):
    return {"$ref": f"#/components/schemas/{name}"}


def rref(name):
    return {"$ref": f"#/components/responses/{name}"}


def op(path, method):
    return P[path][method]


STATUS = {"type": "string", "description": "`success` when the request succeeds.", "example": "success"}


def envelope(name, data_schema, description, extra=None):
    """Named `{status, data}` response wrapper."""
    props = {"status": copy.deepcopy(STATUS), "data": data_schema}
    if extra:
        props.update(extra)
    S[name] = {"type": "object", "description": description, "properties": props}
    return ref(name)


def json_content(schema, example=None, examples=None):
    mt = {"schema": schema}
    if example is not None:
        mt["example"] = example
    if examples is not None:
        mt["examples"] = examples
    return {"application/json": mt}


def set_200(o, schema, code="200", description=None, keep_example=True):
    old = o["responses"].get(code) or o["responses"].get("200") or {}
    oldmt = (old.get("content") or {}).get("application/json", {})
    content = json_content(
        schema,
        oldmt.get("example") if keep_example else None,
        oldmt.get("examples") if keep_example else None,
    )
    o["responses"][code] = {
        "description": description or old.get("description") or "Successful response.",
        "content": content,
    }


def nullable_props(schema_name, keep=()):
    """Mark every property of a pass-through schema nullable (the code copies the
    value from the data store or an upstream service without a default)."""
    for k, v in S[schema_name]["properties"].items():
        if k in keep:
            continue
        if "$ref" in v:
            # 3.0: siblings of $ref are ignored, wrap in allOf to carry nullable
            S[schema_name]["properties"][k] = {"allOf": [v], "nullable": True}
            if "description" in v:
                S[schema_name]["properties"][k]["description"] = v["description"]
                del v["description"]
        else:
            v["nullable"] = True


# ---------------------------------------------------------------------------
# Shared error schemas and responses
# ---------------------------------------------------------------------------
S["ErrorResponse"] = {
    "type": "object",
    "description": (
        "Error body. Most errors are `{\"message\": \"...\", \"status\": \"failed\"}`. "
        "A query parameter or body field that fails validation, or an unexpected server error, "
        "answers `{\"error\": \"...\"}` instead. Refund endpoints add `code` (see `RefundError`). "
        "Every field is optional so one model covers all forms: branch on the HTTP status first."
    ),
    "properties": {
        "message": {"type": "string", "description": "Human-readable error message."},
        "status": {"type": "string", "description": "`failed`.", "example": "failed"},
        "code": {"type": "string", "description": "Machine-readable error code, when the endpoint sends one."},
        "error": {
            "type": "string",
            "description": "Validation or unexpected-error message (validation text such as `\"packageId\" is required`).",
        },
    },
    "example": {"message": "Order not found, please make sure your have provided the correct orderId or referenceId", "status": "failed"},
}

S["RefundIssue"] = {
    "type": "object",
    "description": "Why an eSIM cannot be refunded (`REFUND_NOT_ELIGIBLE`).",
    "properties": {
        "code": {"type": "string", "description": "For example `ESIM_ALREADY_REFUNDED`."},
        "message": {"type": "string"},
    },
}

RE = S["RefundError"]
RE["description"] = (
    "Error body of every refund endpoint, authentication and validation failures included: "
    "`{message, status, code}`, plus `reasons` (for `REFUND_NOT_ELIGIBLE`) and `refundId` "
    "(for `REFUND_REQUEST_ALREADY_EXISTS`). An unexpected server error can still answer `{error}`."
)
code_values = RE["properties"]["code"].pop("enum")
code_values += ["UNAUTHORIZED", "API_KEY_NOT_FOUND", "API_KEY_FORBIDDEN", "API_KEY_USAGE_EXCEEDED"]
RE["properties"]["code"]["description"] = (
    "Error code; branch on it. Known values: " + ", ".join(f"`{c}`" for c in code_values) +
    ". Other upstream codes the API knows can also pass through, so treat unknown values as errors of the HTTP status."
)
RE["properties"]["reasons"] = {
    "type": "array",
    "items": ref("RefundIssue"),
    "description": "Why the eSIM cannot be refunded. Only with `REFUND_NOT_ELIGIBLE`.",
}
RE["properties"]["refundId"]["description"] = "The already-open request. Only with `REFUND_REQUEST_ALREADY_EXISTS`."
RE["properties"]["error"] = {"type": "string", "description": "Only on an unexpected server error."}

RESP = spec["components"].setdefault("responses", {})
RESP.clear()


def err_resp(desc, schema="ErrorResponse", example=None):
    r = {"description": desc, "content": json_content(ref(schema))}
    if example:
        r["content"]["application/json"]["example"] = example
    return r


RESP["BadRequest"] = err_resp(
    "Invalid request. A parameter or body field that fails validation answers `{\"error\": \"...\"}`; "
    "other request errors answer `{\"message\", \"status\": \"failed\"}`. Unknown parameters are rejected too.",
    example={"error": "\"packageId\" is required"},
)
RESP["Unauthorized"] = err_resp(
    "The `Authorization` header is missing or malformed, or the token is disabled or expired.",
    example={"message": "Unauthorized, please make sure your have provided the correct api key", "status": "failed"},
)
RESP["Forbidden"] = err_resp(
    "The token is valid but not allowed to call this endpoint (permissions, IP allowlist, or a feature not enabled for the key).",
    example={"message": "API key does not have permission to access this resource, please make sure your API key has the correct permissions", "status": "failed"},
)
RESP["NotFound"] = err_resp(
    "The access token is not recognised (mistyped or rotated: `API key not found`), or the requested resource does not exist for your account.",
    example={"message": "API key not found, please make sure you have provided a valid API key", "status": "failed"},
)
RESP["Conflict"] = err_resp(
    "The request conflicts with the current state, for example a `referenceId` that is already used or an insufficient balance."
)
RESP["TooManyRequests"] = err_resp(
    "The token's usage limit or rate limit was reached. Retry with backoff.",
    example={"message": "API key usage exceeded or rate limited, please try again later", "status": "failed"},
)
RESP["InternalServerError"] = err_resp(
    "Server or upstream error. Some endpoint-specific failures are also reported as 500 (see the operation description). Retry with backoff unless the message says otherwise.",
)
RESP["ServiceUnavailable"] = err_resp("Temporarily unavailable. Retry shortly.")
RESP["BadGateway"] = err_resp("Issuing with the provider failed.")
RESP["UnprocessableEntity"] = err_resp("The request is well formed but cannot be processed.")

for code, name, desc in [
    ("400", "RefundBadRequest", "`INVALID_PARAMETER`, `REFUND_INVALID_REASON` or `REFUND_NOTES_REQUIRED`. A body that is not valid JSON is `INVALID_PARAMETER` too."),
    ("401", "RefundUnauthorized", "`UNAUTHORIZED`: the `Authorization` header is missing or malformed, or the token is disabled."),
    ("403", "RefundForbidden", "`API_KEY_FORBIDDEN`: the token is not allowed to call this endpoint."),
    ("404", "RefundNotFound", "`API_KEY_NOT_FOUND` (unknown or rotated token), `ESIM_NOT_FOUND` or `REFUND_REQUEST_NOT_FOUND`."),
    ("409", "RefundConflict", "`REFUND_REQUEST_ALREADY_EXISTS` (body carries `refundId`) or `REFUND_INVALID_STATUS`."),
    ("422", "RefundUnprocessable", "`REFUND_NOT_ELIGIBLE` (body carries `reasons`) or `REFUND_PRODUCT_TYPE_NOT_SUPPORTED`."),
    ("429", "RefundTooManyRequests", "`API_KEY_USAGE_EXCEEDED`: usage or rate limit reached."),
    ("500", "RefundInternalServerError", "`REFUND_CREATE_FAILED`, `REFUND_GET_FAILED`, `REFUND_CANCEL_FAILED` or `REFUND_SERVICE_NOT_CONFIGURED`. Retry later."),
]:
    RESP[name] = err_resp(desc, "RefundError")

STD_AUTH = {"401": rref("Unauthorized"), "403": rref("Forbidden"), "404": rref("NotFound"), "429": rref("TooManyRequests")}


def set_errors(o, codes, public=False, overrides=None):
    """Replace error responses. `codes` are extra non-auth codes."""
    keep = {k: v for k, v in o["responses"].items() if k.startswith("2")}
    errs = {}
    if not public:
        errs.update(copy.deepcopy(STD_AUTH))
    m = {"400": "BadRequest", "404": "NotFound", "409": "Conflict", "422": "UnprocessableEntity",
         "500": "InternalServerError", "502": "BadGateway", "503": "ServiceUnavailable"}
    for c in codes:
        errs[c] = rref(m[c])
    errs.setdefault("500", rref("InternalServerError"))
    for c, (desc, example) in (overrides or {}).items():
        r = err_resp(desc, example=example)
        errs[c] = r
    o["responses"] = {**keep, **dict(sorted(errs.items()))}


def set_refund_errors(o, codes):
    keep = {k: v for k, v in o["responses"].items() if k.startswith("2")}
    names = {"400": "RefundBadRequest", "401": "RefundUnauthorized", "403": "RefundForbidden",
             "404": "RefundNotFound", "409": "RefundConflict", "422": "RefundUnprocessable",
             "429": "RefundTooManyRequests", "500": "RefundInternalServerError"}
    o["responses"] = {**keep, **{c: rref(names[c]) for c in sorted(set(codes) | {"401", "403", "404", "429", "500"})}}


def qparam(name, schema, description, required=False, example=None):
    p = {"name": name, "in": "query", "required": required, "description": description, "schema": schema}
    if example is not None:
        p["example"] = example
    return p


def body(schema_name, example=None):
    o = {"required": True, "content": json_content(ref(schema_name))}
    if example is not None:
        o["content"]["application/json"]["example"] = example
    return o


def old_body_example(o):
    try:
        return o["requestBody"]["content"]["application/json"].get("example")
    except KeyError:
        return None


# ---------------------------------------------------------------------------
# Shared / catalog schemas
# ---------------------------------------------------------------------------
for n in ["Pagination"]:
    for k in S[n]["properties"]:
        if S[n]["properties"][k]["type"] == "number":
            S[n]["properties"][k]["type"] = "integer"

S["PackageRequirements"] = {
    "type": "object",
    "description": "What the package needs when you generate the eSIM profile.",
    "properties": {"travelDate": {"type": "boolean", "description": "`true` means `POST /api/esim/apply` needs a `startDate` (`YYYY-MM-DD`)."}},
}
S["SocialAppAvailability"] = {
    "type": "object",
    "description": "Whether the app is expected to work on the package's APN.",
    "properties": {"android": {"type": "boolean"}, "ios": {"type": "boolean"}},
}
S["EsimPackageSocials"] = {
    "type": "object",
    "description": "Per-app availability on this package's APN.",
    "properties": {k: ref("SocialAppAvailability") for k in
                   ["tikTok", "facebook", "x", "snapchat", "google", "telegram", "chatgpt", "gemini", "claude"]},
}

EP = S["EsimPackage"]["properties"]
EP["requirements"] = ref("PackageRequirements")
EP["notes"] = {"type": "array", "items": {"type": "string"}, "description": EP["notes"].get("description", "Extra instructions for this package.")}
EP["isRefundable"] = {"type": "boolean", "description": "`false` when the package's notes say there is no refund after the eSIM is generated."}
EP["apnUsername"] = {"type": "string", "description": "APN username, empty when none."}
EP["apnPassword"] = {"type": "string", "description": "APN password, empty when none."}
EP["ipBreakout"] = {"type": "string", "description": "Country code where the data breaks out to the internet (derived from the APN), for example `GB`."}
EP["withTopUp"] = {"type": "boolean", "description": "Whether the eSIM can be topped up later."}
EP["socials"] = ref("EsimPackageSocials")
nullable_props("EsimPackage", keep=("isRefundable", "apnUsername", "apnPassword", "ipBreakout", "withUsageCheck",
                                    "withThrottle", "throttle", "notes", "socials"))
nullable_props("EsimCountryPackages", keep=("packages",))
nullable_props("Signal")
nullable_props("CompatibleDevice")

# ---------------------------------------------------------------------------
# Health
# ---------------------------------------------------------------------------
o = op("/api/health", "get")
S["HealthResponse"] = {
    "type": "object",
    "properties": {
        "status": copy.deepcopy(STATUS),
        "data": {"type": "string", "format": "date-time", "description": "Server time, ISO 8601.", "example": "2026-12-15T09:30:00.000Z"},
    },
}
o["responses"] = {"200": {"description": "The API is up.", "content": json_content(ref("HealthResponse"), {"status": "success", "data": "2026-12-15T09:30:00.000Z"})}}
o["security"] = []

# ---------------------------------------------------------------------------
# eSIM catalog
# ---------------------------------------------------------------------------
GEO = {"type": "string", "enum": ["local", "regional", "global"]}

o = op("/api/esim/countries", "get")
o["security"] = []
S["EsimCountriesData"] = {"type": "object", "properties": {"countries": {"type": "array", "items": ref("EsimCountry")}}}
set_200(o, envelope("EsimCountriesResponse", ref("EsimCountriesData"), "Supported eSIM destinations."))
set_errors(o, ["400"], public=True)

o = op("/api/esim/packages", "get")
pdesc = {p["name"]: p.get("description", "") for p in o["parameters"]}
o["parameters"] = [
    qparam("page", {"type": "integer", "minimum": 1, "default": 1}, pdesc["page"] or "Page number, starting at 1."),
    qparam("pageSize", {"type": "integer", "minimum": 1, "maximum": 250, "default": 50}, "Destinations per page, from 1 to 250. Default 50."),
    qparam("country", {"type": "string"}, pdesc["country"]),
    qparam("countryCode", {"type": "string"}, pdesc["countryCode"]),
    qparam("code", {"type": "string"}, "Only destinations whose network coverage (`signals[].code`) includes this country code, for example `FR`, so regional and global destinations that cover it are returned too. Accepted by the API; not in the guide."),
    qparam("geography", copy.deepcopy(GEO), pdesc["geography"]),
    qparam("days", {"type": "integer", "minimum": 1}, pdesc["days"]),
    qparam("gbs", {"type": "number"}, pdesc["gbs"]),
    qparam("isUnlimited", {"type": "boolean"}, pdesc["isUnlimited"]),
    qparam("packageId", {"type": "string"}, pdesc["packageId"]),
]
S["EsimPackagesData"] = {"type": "object", "properties": {"packages": {"type": "array", "items": ref("EsimCountryPackages")}}}
set_200(o, envelope("EsimPackagesResponse", ref("EsimPackagesData"), "One page of eSIM destinations with their packages.",
                    {"pagination": ref("Pagination")}))
set_errors(o, ["400"])

o = op("/api/compatible-devices", "get")
set_200(o, envelope("CompatibleDevicesResponse", {"type": "array", "items": ref("CompatibleDevice")}, "eSIM-compatible devices."))
set_errors(o, [])

# ---------------------------------------------------------------------------
# Orders
# ---------------------------------------------------------------------------
S["OrderItemInput"] = {
    "type": "object",
    "required": ["packageId", "quantity"],
    "properties": {
        "packageId": {"type": "string", "description": "The `packageId` from `GET /api/esim/packages`.", "example": "esim-cambodia-7days-1gb-all"},
        "quantity": {"type": "integer", "minimum": 1, "description": "How many eSIMs of this package to buy. At least 1; the total across all items cannot exceed 5.", "example": 1},
    },
}
S["CreateEsimOrderRequest"] = {
    "type": "object",
    "required": ["items"],
    "properties": {
        "items": {"type": "array", "minItems": 1, "items": ref("OrderItemInput"), "description": "The eSIMs to buy. At least one item; total quantity at most 5."},
        "referenceId": {"type": "string", "description": "Your own ID for the order. Optional, but must be unique in your account (`409` if reused)."},
    },
    "description": "Body of `POST /api/esim/order` and `POST /api/esim/order/instant`. No other fields are accepted: `startDate` is rejected with `400`.",
}
EXAMPLE_ORDER = {"items": [{"packageId": "esim-cambodia-7days-1gb-all", "quantity": 1}], "referenceId": "ref-123456"}

for n in ["OrderItem", "EsimOrder", "InstantEsimOrder"]:
    nullable_props(n, keep=("items", "esims", "currency", "type", "referenceId"))
S["EsimOrder"]["properties"]["referenceId"]["description"] = (
    "Your reference ID. Present on create/top-up responses (empty string when none was sent) and on "
    "`GET /api/esim/order?referenceId=`; omitted on lookups by `orderId` and in `GET /api/esim/orders`."
)
S["OrderItem"]["properties"]["type"]["description"] = "The item type. Always `esim` (top-up items too)."

o = op("/api/esim/order", "post")
o["requestBody"] = body("CreateEsimOrderRequest", EXAMPLE_ORDER)
set_200(o, envelope("EsimOrderResponse", ref("EsimOrder"), "An eSIM order."))
set_errors(o, ["400", "409"])

o = op("/api/esim/order", "get")
for p in o["parameters"]:
    p["description"] = p.get("description", "") + " Send exactly one of `orderId` and `referenceId`."
set_200(o, ref("EsimOrderResponse"))
set_errors(o, ["400"])

S["CreateTopUpOrderRequest"] = {
    "type": "object",
    "required": ["iccid", "packageId"],
    "properties": {
        "iccid": {"type": "string", "description": "The ICCID of the eSIM to top up."},
        "packageId": {"type": "string", "description": "The `packageId` of a compatible top-up package (`GET /api/esim/topup/packages`)."},
        "referenceId": {"type": "string", "description": "Your own ID for the order. Must be unique in your account (`409` if reused)."},
    },
}
o = op("/api/esim/order/topup", "post")
o["requestBody"] = body("CreateTopUpOrderRequest", {"iccid": "894000000000029365", "packageId": "esim-cambodia-7days-1gb-all", "referenceId": "ref-topup-123456"})
set_200(o, ref("EsimOrderResponse"))
set_errors(o, ["400", "409"])
o["description"] = (o.get("description", "") +
                    " If the eSIM does not support top-ups the API answers `500` \"eSIM topup is unavailable for this eSIM\"; do not retry it.").strip()

S["EsimOrderRecovery"] = {
    "type": "object",
    "description": "Present when an instant order was created but its eSIMs could not be generated because the package needs a travel date.",
    "properties": {
        "orderId": {"type": "string"},
        "referenceId": {"type": "string"},
        "hint": {"type": "string"},
    },
}
S["InstantEsimOrderError"] = {
    "allOf": [ref("ErrorResponse"), {"type": "object", "properties": {"recovery": ref("EsimOrderRecovery")}}],
    "description": "Error body of the instant order. `recovery` is set when the order was created but not applied (package needs `startDate`): finish with `POST /api/esim/apply`.",
}
o = op("/api/esim/order/instant", "post")
o["requestBody"] = body("CreateEsimOrderRequest", EXAMPLE_ORDER)
set_200(o, envelope("InstantEsimOrderResponse", ref("InstantEsimOrder"), "An instant eSIM order with its generated eSIMs."))
set_errors(o, ["409"])
o["responses"]["400"] = {
    "description": "Invalid request (validation `{error}`, for example a `startDate` field), invalid quantity, or the package needs a travel date. In the last case the order was created and the body carries `recovery`.",
    "content": json_content(ref("InstantEsimOrderError")),
}
o["responses"] = dict(sorted(o["responses"].items()))

o = op("/api/esim/orders", "get")
o["parameters"] = [p for p in o["parameters"] if p["name"] != "referenceId"]
for p in o["parameters"]:
    if p["name"] == "limit":
        p["schema"] = {"type": "integer", "minimum": 1, "default": 50}
S["EsimOrdersData"] = {"type": "object", "properties": {"orders": {"type": "array", "items": ref("EsimOrder")}}}
set_200(o, envelope("EsimOrdersResponse", ref("EsimOrdersData"), "Your API orders, newest first."))
set_errors(o, ["400"])

# ---------------------------------------------------------------------------
# eSIMs
# ---------------------------------------------------------------------------
S["EsimDataInfo"] = {"type": "object", "properties": {"isUnlimited": {"type": "boolean", "nullable": True}}}
S["EsimCallInfo"] = {"type": "object", "properties": {"withCall": {"type": "boolean", "nullable": True}, "callType": {"type": "string", "nullable": True}}}
S["EsimSmsInfo"] = {"type": "object", "properties": {"withSMS": {"type": "boolean", "nullable": True}, "smsType": {"type": "string", "nullable": True}}}
E = S["Esim"]["properties"]
E["data"] = ref("EsimDataInfo")
E["call"] = ref("EsimCallInfo")
E["sms"] = ref("EsimSmsInfo")
E["requirements"] = ref("PackageRequirements")
E["notes"] = {"type": "array", "items": {"type": "string"}, "description": "Extra instructions for this eSIM. Show them to your customer."}
E["status"]["description"] = "eSIM status, for example `NEW`, `READY`, `INSTALLED`, `REVOKED`, `EXPIRED` or `UNKNOWN`."
nullable_props("Esim", keep=("withUsageCheck", "esim", "apn", "data", "call", "sms", "requirements", "notes"))
S["EsimProfile"]["properties"]["status"] = {"type": "string", "description": "Profile status; `PENDING` while it is still being generated."}
nullable_props("EsimProfile", keep=("iosQuickInstall", "androidQuickInstall"))
nullable_props("Apn")

S["ApplyEsimProfileRequest"] = {
    "type": "object",
    "description": "Send exactly one of `esimId` and `referenceId` (both or neither answers `400`).",
    "properties": {
        "esimId": {"type": "string", "description": "Generates the profile of one eSIM. Response `data` is one eSIM."},
        "referenceId": {"type": "string", "description": "Generates the profiles of every eSIM of the order created with this `referenceId`. Response `data` is an array."},
        "startDate": {
            "type": "string", "format": "date", "example": "2026-07-01",
            "description": "Travel start date, `YYYY-MM-DD`, at least two days after today. Required when the package's `requirements.travelDate` is `true`; ignored otherwise.",
        },
    },
}
o = op("/api/esim/apply", "post")
o["requestBody"] = body("ApplyEsimProfileRequest", {"esimId": "b06036c5-eadc-4f88-aa31-8c207fec91ec"})
set_200(o, envelope(
    "ApplyEsimProfileResponse",
    {"oneOf": [ref("Esim"), {"type": "array", "items": ref("Esim")}],
     "description": "One eSIM when you sent `esimId`; an array of eSIMs when you sent `referenceId`."},
    "Generated eSIM profile(s).",
))
set_errors(o, ["400"])
o["description"] = (o.get("description", "") +
                    " Note: \"eSIM is still pending processing\", a missing or malformed `startDate`, and a `startDate` less than two days out currently answer `500`.").strip()

o = op("/api/esim/usage", "get")
nullable_props("EsimUsage", keep=("iccid",))
set_200(o, envelope("EsimUsageResponse", ref("EsimUsage"), "eSIM usage."))
set_errors(o, ["400"])
o["description"] = (o.get("description", "") + " If usage cannot be read the API answers `500` \"Usage not available or found\".").strip()

S["EsimDataUsage"] = {
    "type": "object",
    "properties": {
        "date": {"type": "string", "nullable": True, "description": "Day, `YYYYMMDD`."},
        "usage": {"type": "number", "nullable": True, "description": "Data used that day."},
        "location": {"type": "string", "nullable": True},
    },
}
nullable_props("EsimUsageDetails", keep=("iccid", "dataUsages"))
S["EsimUsageDetails"]["properties"]["dataUsages"] = {"type": "array", "nullable": True, "items": ref("EsimDataUsage"), "description": "Data used per day and location."}
o = op("/api/esim/usage/details", "get")
set_200(o, envelope("EsimUsageDetailsResponse", ref("EsimUsageDetails"), "eSIM usage with daily breakdown."))
set_errors(o, ["400"])

S["TopUpPackageData"] = {"type": "object", "properties": {"isUnlimited": {"type": "boolean", "nullable": True}, "dataAmount": {"type": "number", "nullable": True}, "dataUnit": {"type": "string", "nullable": True}}}
S["TopUpPackageCall"] = {"type": "object", "properties": {"withCall": {"type": "boolean", "nullable": True}, "callType": {"type": "string", "nullable": True}, "callAmount": {"type": "number", "nullable": True}, "callUnit": {"type": "string", "nullable": True}}}
S["TopUpPackageSms"] = {"type": "object", "properties": {"withSMS": {"type": "boolean", "nullable": True}, "smsType": {"type": "string", "nullable": True}, "smsAmount": {"type": "number", "nullable": True}, "smsUnit": {"type": "string", "nullable": True}}}
T = S["TopUpPackage"]["properties"]
T["data"] = ref("TopUpPackageData")
T["call"] = ref("TopUpPackageCall")
T["sms"] = ref("TopUpPackageSms")
T["withTopUp"] = {"type": "boolean"}
T["requirements"] = ref("PackageRequirements")
T["notes"] = {"type": "array", "items": {"type": "string"}}
nullable_props("TopUpPackage", keep=("withUsageCheck", "apn", "data", "call", "sms", "requirements", "notes"))

o = op("/api/esim/topup/packages", "get")
for p in o["parameters"]:
    if p["name"] == "days":
        p["schema"] = {"type": "integer", "minimum": 1}
set_200(o, envelope("TopUpPackagesResponse", {"type": "array", "items": ref("TopUpPackage")}, "Compatible top-up packages. Empty when none fits."))
set_errors(o, ["400"])

o = op("/api/esim/history", "get")
set_200(o, envelope("EsimPackagesHistoryResponse", {"type": "array", "items": ref("OrderItem")}, "Packages applied to the eSIM."))
set_errors(o, ["400"])

o = op("/api/esim", "get")
for p in o["parameters"]:
    p["description"] = p.get("description", "") + " Send exactly one of `iccid` and `esimId`."
set_200(o, envelope("EsimResponse", ref("Esim"), "One eSIM."))
set_errors(o, ["400"])

S["EsimsByReferenceData"] = {"type": "object", "properties": {"esims": {"type": "array", "items": ref("Esim")}}}
o = op("/api/esims", "get")
for p in o["parameters"]:
    if p["name"] == "limit":
        p["schema"] = {"type": "integer", "minimum": 1, "default": 50}
    if p["name"] == "referenceId":
        p["description"] = "Only the eSIMs of the order created with this `referenceId`. `status` and `limit` are then ignored, `data` becomes `{\"esims\": [...]}`, and an unknown `referenceId` answers `404`."
set_200(o, envelope(
    "EsimsResponse",
    {"oneOf": [{"type": "array", "items": ref("Esim")}, ref("EsimsByReferenceData")],
     "description": "An array of eSIMs; an object `{esims: [...]}` when you sent `referenceId`."},
    "eSIMs of your account.",
))
set_errors(o, ["400"])

S["SendEsimSmsRequest"] = {
    "type": "object", "required": ["iccid", "message"],
    "properties": {"iccid": {"type": "string", "description": "The ICCID of the eSIM."}, "message": {"type": "string", "description": "The text to send."}},
}
o = op("/api/esim/sms", "post")
o["requestBody"] = body("SendEsimSmsRequest", {"iccid": "894000000000029365", "message": "Hello Customer!"})
S["SendEsimSmsResponse"] = {"type": "object", "properties": {"status": copy.deepcopy(STATUS), "message": {"type": "string"}}}
o["responses"]["200"] = {"description": "SMS sent.", "content": json_content(ref("SendEsimSmsResponse"), {"status": "success", "message": "SMS sent to eSIM with ICCID 894000000000029365 successfully"})}
set_errors(o, ["400", "422"], overrides={"502": ("The provider failed to send the SMS (the eSIM does not support SMS).", None)})

S["CreateEsimLinkRequest"] = {
    "type": "object",
    "description": "Send exactly one of `iccid` and `esimId` (both or neither answers `400`).",
    "properties": {"iccid": {"type": "string", "description": "The ICCID of the eSIM."}, "esimId": {"type": "string", "description": "The ID of the eSIM."}},
}
o = op("/api/esim/link", "post")
o["requestBody"] = body("CreateEsimLinkRequest", {"iccid": "894000000000029365"})
nullable_props("EsimLink", keep=("whatsappLink",))
set_200(o, envelope("EsimLinkResponse", ref("EsimLink"), "The eSIMs Link of the eSIM."))
set_errors(o, ["400"])

o = op("/api/esim/events", "get")
for p in o["parameters"]:
    p["description"] = p.get("description", "") + " Send exactly one of `iccid`, `esimId` and `referenceId`."
S["EsimLocation"] = {"type": "object", "description": "A location record of the eSIM. Fields depend on the source; more keys than these can be present.",
                     "properties": {"timeStamp": {"type": "number", "nullable": True}, "dateTime": {"type": "string", "nullable": True}}}
EV = S["EsimEvents"]
EV["description"] = (
    "Not wrapped in `status`/`data`. When no events are recorded yet the body is instead "
    "`{\"status\": \"success\", \"message\": \"No events found\", \"data\": []}`; this model has the fields of both forms."
)
EV["properties"]["locations"] = {"type": "array", "items": ref("EsimLocation"), "description": "Location records, newest first."}
EV["properties"]["createdAt"] = {"type": "number"}
EV["properties"]["updatedAt"] = {"type": "number"}
nullable_props("EsimEvents", keep=("events", "locations"))
EV["properties"]["status"] = {"type": "string", "description": "Only when no events are found: `success`."}
EV["properties"]["message"] = {"type": "string", "description": "Only when no events are found: `No events found`."}
EV["properties"]["data"] = {"type": "array", "items": {"type": "object"}, "description": "Only when no events are found: an empty array."}
nullable_props("EsimEvent")
o["responses"]["200"]["content"]["application/json"]["schema"] = ref("EsimEvents")
set_errors(o, ["400"])

# ---------------------------------------------------------------------------
# Balance
# ---------------------------------------------------------------------------
o = op("/api/balance", "get")
set_200(o, envelope("BalanceResponse", ref("Balance"), "Your balance."))
set_errors(o, [])

# ---------------------------------------------------------------------------
# Vouchers
# ---------------------------------------------------------------------------
V = S["Voucher"]["properties"]
V["status"] = {"type": "string", "description": "`ACTIVE`, `REDEEMED` or `CANCELLED`."}
V["redeemedAt"] = {"type": "number", "nullable": True, "description": V["redeemedAt"].get("description", "When it was redeemed, Unix seconds; null until then.")}
for k in ["package", "destination", "price", "esimId", "orderId", "createdAt", "updatedAt", "packageId"]:
    V[k]["nullable"] = True

o = op("/api/esim/vouchers", "post")
old = o["requestBody"]["content"]["application/json"]
S["CreateVouchersRequest"] = old["schema"]
o["requestBody"] = body("CreateVouchersRequest", old.get("example"))
cvd = o["responses"]["201"]["content"]["application/json"]["schema"]["properties"]["data"]
for k in ["requestedQuantity", "quantity"]:
    cvd["properties"][k]["type"] = "integer"
S["CreateVouchersData"] = cvd
set_200(o, envelope("CreateVouchersResponse", ref("CreateVouchersData"), "The vouchers created."), code="201")
set_errors(o, ["400", "409", "503"])

o = op("/api/esim/vouchers", "get")
S["VouchersData"] = o["responses"]["200"]["content"]["application/json"]["schema"]["properties"]["data"]
set_200(o, envelope("VouchersResponse", ref("VouchersData"), "Your vouchers, newest first."))
set_errors(o, ["400"])

for path in ["/api/esim/voucher/{voucherId}", "/api/esim/voucher/code/{code}"]:
    o = op(path, "get")
    set_200(o, ref("VoucherResponse") if "VoucherResponse" in S else envelope("VoucherResponse", ref("Voucher"), "One voucher."))
    set_errors(o, [])

o = op("/api/esim/voucher/{voucherId}/revoke", "put")
rv = o["responses"]["200"]["content"]["application/json"]["schema"]["properties"]["data"]
rv["properties"]["status"] = {"type": "string", "description": "The voucher status after revoking, normally `CANCELLED`."}
S["RevokedVoucher"] = rv
set_200(o, envelope("RevokeVoucherResponse", ref("RevokedVoucher"), "The revoked voucher."))
set_errors(o, ["409"])

# ---------------------------------------------------------------------------
# Refunds
# ---------------------------------------------------------------------------
RR = S["RefundRequest"]["properties"]
RR["status"] = {"type": "string", "description": "`PENDING`, `PROCESSING`, `REFUNDED`, `REJECTED` or `CANCELLED`."}
RR["reason"] = {"type": "string", "description": "The reason you sent. See `RefundReason`."}
S["RefundItem"] = RR["item"]
S["RefundItem"]["description"] = "What was refunded. `esimId` and `orderId` are always set; the other keys only when they have a value."
RR["item"] = ref("RefundItem")
S["RefundTransaction"] = {
    "type": "object", "nullable": True,
    "description": "The refund transaction, once refunded to the original payment method; null otherwise.",
    "properties": {
        "id": {"type": "string", "description": "Refund ID of the payment (for example a Stripe refund ID)."},
        "paymentMethod": {"type": "string"},
        "paymentStatus": {"type": "string"},
        "refundedAt": {"type": "number", "description": "Unix seconds."},
    },
}
RR["transaction"] = ref("RefundTransaction")
RR["rejectionReason"] = {
    "type": "string", "nullable": True,
    "description": "Why support rejected it: `DATA_USED`, `ESIM_ACTIVATED`, `OUTSIDE_REFUND_WINDOW`, `ESIM_EXPIRED`, `NETWORK_CONDITIONS_ONLY`, `INSUFFICIENT_INFORMATION`, `DUPLICATE_REQUEST` or `OTHER`; null unless rejected.",
}
S["RefundHistoryEntry"] = {"type": "object", "properties": {"status": {"type": "string"}, "at": {"type": "number", "description": "Unix seconds."}}}
RR["history"] = {"type": "array", "items": ref("RefundHistoryEntry"), "description": "Status changes, oldest first."}
S["RefundTracking"] = {"type": "object", "description": "Where to poll the new request.", "properties": {"method": {"type": "string", "example": "GET"}, "path": {"type": "string", "example": "/api/refund?refundId=9f3c1c0e-6a52-4b8e-9d0a-0d3f1e2a7c11"}}}
S["CreatedRefundRequest"] = {"allOf": [ref("RefundRequest"), {"type": "object", "properties": {"tracking": ref("RefundTracking")}}]}

for n in ["CreateRefundRequest", "BulkRefundEntry"]:
    S[n].pop("oneOf", None)
    S[n]["description"] = ("For `productType` `esim`, send exactly one of `iccid` and `esimId`. "
                           "`notes` (10 to 1000 characters) is required when `reason` is `OTHER`.")
    S[n]["properties"]["notes"]["description"] = "Up to 1000 characters. Required, at least 10 characters, when `reason` is `OTHER`."
S["CreateRefundRequest"]["properties"]["productType"]["description"] = "What is refunded. Only `esim` is supported (anything else answers `422`)."

S["BulkRefundError"] = {
    "type": "object",
    "properties": {
        "code": {"type": "string"},
        "message": {"type": "string"},
        "reasons": {"type": "array", "items": ref("RefundIssue")},
        "refundId": {"type": "string"},
    },
}
BR = S["BulkRefundResult"]["properties"]
BR["error"] = ref("BulkRefundError")
BR["index"]["type"] = "integer"
BR["duplicateOf"]["type"] = "integer"
BR["status"] = {"type": "string", "description": "`CREATED`, `FAILED` or `DUPLICATE`."}

o = op("/api/refund", "post")
ex = o["responses"]["201"]["content"]["application/json"].get("example")
set_200(o, envelope("CreateRefundResponse", ref("CreatedRefundRequest"), "The refund request was received.",
                    {"message": {"type": "string", "example": "Refund request received"}}), code="201")
if ex:
    o["responses"]["201"]["content"]["application/json"]["example"] = {"status": "success", "message": "Refund request received", "data": ex}
set_refund_errors(o, ["400", "404", "409", "422"])

o = op("/api/refund", "get")
for p in o["parameters"]:
    p["description"] = p.get("description", "") + " Send exactly one of `refundId`, `esimId` and `iccid`."
set_200(o, envelope("RefundRequestResponse", ref("RefundRequest"), "One refund request."), description="The refund request (for `esimId`/`iccid`: the newest one of that eSIM).")
set_refund_errors(o, ["400", "404"])

S["BulkRefundSummary"] = {"type": "object", "properties": {k: {"type": "integer"} for k in ["requested", "created", "failed", "duplicates"]}}
S["BulkRefundData"] = {"type": "object", "properties": {"summary": ref("BulkRefundSummary"), "results": {"type": "array", "items": ref("BulkRefundResult")}}}
S["CreateBulkRefundRequest"] = op("/api/refund/bulk", "post")["requestBody"]["content"]["application/json"]["schema"]
o = op("/api/refund/bulk", "post")
o["requestBody"] = body("CreateBulkRefundRequest", old_body_example(o))
ex = o["responses"]["200"]["content"]["application/json"].get("example")
set_200(o, envelope("BulkRefundResponse", ref("BulkRefundData"), "One result per entry."))
if ex:
    o["responses"]["200"]["content"]["application/json"]["example"] = {"status": "success", "data": ex}
set_refund_errors(o, ["400", "422"])

o = op("/api/refunds", "get")
for p in o["parameters"]:
    if p["name"] == "limit":
        p["schema"] = {"type": "integer", "minimum": 1, "maximum": 100}
    if p["name"] in ("esimId", "iccid"):
        p["description"] = p.get("description", "") + " Send at most one of `esimId` and `iccid`."
lst = o["responses"]["200"]["content"]["application/json"]["schema"]
lst["properties"]["nextCursor"] = {"type": "string", "nullable": True, "description": "Send it back as `cursor` to get the next page. `null` on the last page."}
S["RefundRequestList"] = lst
ex = o["responses"]["200"]["content"]["application/json"].get("example")
set_200(o, envelope("RefundRequestsResponse", ref("RefundRequestList"), "A page of refund requests, newest first."))
if ex:
    o["responses"]["200"]["content"]["application/json"]["example"] = {"status": "success", "data": ex}
set_refund_errors(o, ["400"])

o = op("/api/refund/{refundId}/cancel", "put")
set_200(o, ref("RefundRequestResponse"), description="The cancelled request (`status` `CANCELLED`).")
set_refund_errors(o, ["400", "404", "409"])

# ---------------------------------------------------------------------------
# Insurance
# ---------------------------------------------------------------------------
S["InsuranceCountry"]["properties"]["geography"] = {"type": "string", "description": "`local`, `regional` or `global`."}
o = op("/api/insurance/countries", "get")
o["security"] = []
S["InsuranceCountriesData"] = {"type": "object", "properties": {"countries": {"type": "array", "items": ref("InsuranceCountry")}}}
set_200(o, envelope("InsuranceCountriesResponse", ref("InsuranceCountriesData"), "Countries with insurance products."))
set_errors(o, ["400"], public=True)

IP_ = S["InsuranceProduct"]["properties"]
IP_["geography"] = {"type": "string", "description": "`local`, `regional` or `global`."}
IP_["description"] = {"type": "string", "description": "A description of the product."}
for k in ["coverages", "eligibleNationality", "eligibleNationCodes", "benefits"]:
    IP_[k] = {"type": "array", "items": {"type": "string"}, "description": IP_[k].get("description", "")}
nullable_props("InsuranceProduct", keep=("coverages", "eligibleNationality", "eligibleNationCodes", "benefits", "packages"))
S["InsurancePackage"]["properties"]["notes"] = {"type": "array", "items": {"type": "string"}}
nullable_props("InsurancePackage", keep=("currency", "requirements", "notes"))

o = op("/api/insurance/packages", "get")
for p in o["parameters"]:
    if p["name"] == "geography":
        p["schema"] = copy.deepcopy(GEO)
S["InsurancePackagesData"] = {"type": "object", "properties": {"packages": {"type": "array", "items": ref("InsuranceProduct")}}}
set_200(o, envelope("InsurancePackagesResponse", ref("InsurancePackagesData"), "Insurance products with their packages."))
set_errors(o, ["400"])

o = op("/api/insurance/package", "get")
set_200(o, envelope("InsurancePackageResponse", ref("InsuranceProduct"), "The product that holds the package, with only that package in `packages`."))
set_errors(o, ["400"])

S["CreateInsuranceOrderItem"] = {
    "type": "object", "required": ["packageId", "quantity"],
    "properties": {
        "packageId": {"type": "string", "pattern": "^insurance-", "description": "The ID of the insurance package. Must start with `insurance-`.", "example": "insurance-saudi-arabia-individual-7days"},
        "quantity": {"type": "integer", "minimum": 1, "description": "Policies to reserve for this package. Total across items at most 5."},
    },
}
S["CreateInsuranceOrderRequest"] = {
    "type": "object", "required": ["items"],
    "properties": {
        "items": {"type": "array", "minItems": 1, "items": ref("CreateInsuranceOrderItem")},
        "referenceId": {"type": "string", "description": "Your own ID for the order. Must be unique in your account (`409` if reused)."},
    },
}
o = op("/api/insurance/order", "post")
o["requestBody"] = body("CreateInsuranceOrderRequest", old_body_example(o))
nullable_props("InsuranceOrder", keep=("referenceId", "items"))
nullable_props("InsuranceOrderItem", keep=("package", "type", "price", "currency"))
set_200(o, envelope("InsuranceOrderResponse", ref("InsuranceOrder"), "An insurance order."))
set_errors(o, ["400", "409"])

o = op("/api/insurance/order", "get")
for p in o["parameters"]:
    p["description"] = p.get("description", "") + " Send exactly one of `orderId` and `referenceId`."
set_200(o, ref("InsuranceOrderResponse"))
set_errors(o, ["400"])

o = op("/api/insurance/orders", "get")
for p in o["parameters"]:
    if p["name"] == "limit":
        p["schema"] = {"type": "integer", "minimum": 1, "default": 50}
S["InsuranceOrdersData"] = {"type": "object", "properties": {"orders": {"type": "array", "items": ref("InsuranceOrder")}}}
set_200(o, envelope("InsuranceOrdersResponse", ref("InsuranceOrdersData"), "Your insurance orders, newest first."))
set_errors(o, ["400"])

AIR = S["ApplyInsuranceRequest"]
S["InsuranceInsurer"] = AIR["properties"]["insurer"]
S["InsuranceInsurer"]["description"] = S["InsuranceInsurer"].get("description", "The primary insured traveller.")
AIR["properties"]["insurer"] = ref("InsuranceInsurer")
S["InsurancePolicyCoverage"] = S["InsurancePolicy"]["properties"]["coverage"]
S["InsurancePolicyCoverage"]["properties"]["benefits"] = {"type": "array", "items": {"type": "string"}}
S["InsurancePolicy"]["properties"]["coverage"] = ref("InsurancePolicyCoverage")
pol = S["InsurancePolicy"]["properties"]["policy"]
pol["type"] = "object"
pol["nullable"] = True
S["InsurancePolicyDocument"] = pol
S["InsurancePolicy"]["properties"]["policy"] = ref("InsurancePolicyDocument")
S["InsurancePolicy"]["properties"]["status"] = {"type": "string", "description": "Policy status: `NEW`, `PENDING`, `ISSUED`, `ACTIVE`, `EXPIRED`, `CANCELLED`, `REQUIRE_ACTION` or `UNKNOWN`."}
S["InsurancePolicy"]["properties"]["expiredAt"]["description"] = (S["InsurancePolicy"]["properties"]["expiredAt"].get("description", "") + " `-1` when not set.").strip()

o = op("/api/insurance/apply", "post")
set_200(o, envelope("InsurancePolicyResponse", ref("InsurancePolicy"), "An insurance policy."))
set_errors(o, ["400", "409", "502"])

o = op("/api/insurance/policy", "get")
set_200(o, ref("InsurancePolicyResponse"))
set_errors(o, ["400"])

o = op("/api/insurance/policies", "get")
for p in o["parameters"]:
    if p["name"] == "limit":
        p["schema"] = {"type": "integer", "minimum": 1, "default": 50}
    if p["name"] == "status":
        # plain string: an enum here would collide with RefundStatus constants in the Go client
        p["schema"] = {"type": "string"}
        p["description"] = "Only policies with this status: `NEW`, `PENDING`, `ISSUED`, `ACTIVE`, `EXPIRED`, `CANCELLED`, `REQUIRE_ACTION` or `UNKNOWN`."
S["InsurancePoliciesData"] = {"type": "object", "properties": {"policies": {"type": "array", "items": ref("InsurancePolicy")}}}
set_200(o, envelope("InsurancePoliciesResponse", ref("InsurancePoliciesData"), "Your policies, newest first."))
set_errors(o, ["400"])

# ---------------------------------------------------------------------------
# Exchange rates
# ---------------------------------------------------------------------------
S["Currency"] = {"type": "object", "properties": {
    "name": {"type": "string", "nullable": True, "example": "United States dollar"},
    "code": {"type": "string", "nullable": True, "example": "USD"},
    "symbol": {"type": "string", "nullable": True, "example": "$"}}}
S["ExchangeRate"] = {"type": "object", "properties": {
    "source": {"type": "string", "nullable": True, "description": "Source currency code.", "example": "USD"},
    "target": {"type": "string", "nullable": True, "description": "Target currency code.", "example": "EUR"},
    "rate": {"type": "number", "nullable": True, "description": "How many units of `target` one unit of `source` buys.", "example": 0.9231},
    "datetime": {"type": "string", "nullable": True, "description": "The time the rate applies to, for example `2023-01-01T00:00:00+0000`.", "example": "2023-01-01T00:00:00+0000"}}}

o = op("/api/currencies", "get")
o["responses"]["200"] = {"description": "Supported currencies.", "content": json_content(
    envelope("CurrenciesResponse", {"type": "array", "items": ref("Currency")}, "Supported currencies."),
    {"status": "success", "data": [{"name": "United States dollar", "code": "USD", "symbol": "$"}, {"name": "Euro", "code": "EUR", "symbol": "€"}]})}
set_errors(o, [])

o = op("/api/rates", "get")
for p in o["parameters"]:
    if p["name"] in ("source", "target"):
        p["required"] = False
        p["description"] = p.get("description", "") + " Optional: leave it out to get every currency. A comma-separated list (`USD,CAD`) is accepted."
    if p["name"] in ("datetime", "from", "to"):
        p["description"] = p.get("description", "") + " ISO 8601 (for example `2023-01-01T00:00:00Z`) or Unix seconds."
o["responses"]["200"] = {"description": "Exchange rates, one entry per currency pair (and per interval for historical requests).", "content": json_content(
    envelope("ExchangeRatesResponse", {"type": "array", "items": ref("ExchangeRate")}, "Exchange rates."),
    {"status": "success", "data": [{"source": "USD", "target": "EUR", "rate": 0.9231, "datetime": "2023-01-01T00:00:00+0000"}]})}
set_errors(o, ["400"])

# ---------------------------------------------------------------------------
# Affiliate
# ---------------------------------------------------------------------------
AP = S["AffiliatePackage"]["properties"]
AP["planLink"] = {"type": "string", "description": "Your referral link to the package's own page on getroamify.com."}
AP["prices"] = {"type": "object", "additionalProperties": {"type": "number"}, "description": "Price in each supported currency, keyed by currency code (only `USD` if rates are unavailable)."}
AP["withThrottle"] = {"type": "boolean"}
AP["throttle"] = ref("Throttle")
AP["sms"] = {"type": "string", "description": "SMS label. Only when `withSMS` is `true`."}
AP["call"] = {"type": "string", "description": "Call label. Only when `withCall` is `true`."}
nullable_props("AffiliatePackage", keep=("coverages", "networks", "link", "planLink", "prices", "withThrottle", "throttle"))
S["AffiliateCountry"]["properties"]["countrySlug"] = {"type": "string"}
nullable_props("AffiliateCountry", keep=("packages",))

o = op("/api/esim/{partnerSlug}/packages", "get")
o["parameters"] = [p for p in o["parameters"] if p["in"] == "path"] + [
    qparam("countryCode", {"type": "string"}, "Only destinations with this country code."),
    qparam("country", {"type": "string"}, "Alias of `countryCode` (affiliates have always sent the code here). Used only when `countryCode` is absent."),
    qparam("code", {"type": "string"}, "Only destinations whose network coverage includes this country code."),
    qparam("geography", copy.deepcopy(GEO), "`local`, `regional` or `global`."),
    qparam("days", {"type": "integer", "minimum": 1}, "Only packages valid for exactly this many days."),
    qparam("gbs", {"type": "number"}, "Only packages with exactly this much data, in GB."),
    qparam("isUnlimited", {"type": "boolean"}, "Send `true` to return only unlimited packages."),
    qparam("packageId", {"type": "string"}, "Only the package with this ID."),
]
S["AffiliatePackagesData"] = {"type": "object", "properties": {"packages": {"type": "array", "items": ref("AffiliateCountry")}}}
set_200(o, envelope("AffiliatePackagesResponse", ref("AffiliatePackagesData"), "Packages you can promote, grouped by destination."))
set_errors(o, ["400"])

# InsurancePolicyStatus is no longer referenced (status fields are plain strings);
# left in, its constants collide with RefundStatus in the Go client.
del S["InsurancePolicyStatus"]

# ---------------------------------------------------------------------------
# 3.1 -> 3.0.3 conversion
# ---------------------------------------------------------------------------
spec["openapi"] = "3.0.3"
spec["info"]["description"] = (
    "OpenAPI description of the Roamify partner API (eSIMs, vouchers, refunds, insurance, exchange rates "
    "and affiliate links). Checked against the API code and the documentation at https://docs.getroamify.com. "
    "Webhook payloads are described under `x-webhooks` and as component schemas."
)
if "webhooks" in spec:
    spec["x-webhooks"] = spec.pop("webhooks")


def convert(node):
    if isinstance(node, dict):
        t = node.get("type")
        if isinstance(t, list):
            non_null = [x for x in t if x != "null"]
            if "null" in t:
                node["nullable"] = True
            node["type"] = non_null[0] if len(non_null) == 1 else non_null[0]
            if node["type"] != "object" and "properties" in node and len(non_null) == 1:
                pass
        if "enum" in node and None in node["enum"]:
            node["enum"] = [e for e in node["enum"] if e is not None]
            node["nullable"] = True
        if "examples" in node and isinstance(node["examples"], list):
            ex = node.pop("examples")
            if ex and "example" not in node:
                node["example"] = ex[0]
        if "const" in node:
            node["enum"] = [node.pop("const")]
        if node.get("type") == "array" and "items" not in node:
            node["items"] = {}
        for k, v in list(node.items()):
            if k in ("example",):
                continue
            if k == "examples" and isinstance(v, dict):
                # media-type examples map: don't descend into example values
                for ev in v.values():
                    if isinstance(ev, dict):
                        for kk, vv in ev.items():
                            if kk != "value":
                                convert(vv)
                continue
            convert(v)
    elif isinstance(node, list):
        for i in node:
            convert(i)


convert(spec)

# transaction properties with empty schemas: give them types
for k, t in [("id", "string"), ("paymentMethod", "string"), ("paymentStatus", "string"), ("refundedAt", "number")]:
    S["RefundTransaction"]["properties"][k].setdefault("type", t)

# --- SDK generator settings -------------------------------------------------------------
# Two responses send different shapes depending on the query. Generated clients (Go, Java,
# .NET, Dart) cannot decode "one object or an array" safely, so `data` is left untyped
# there and each SDK hands it back as plain JSON (map / array).
for name in ("ApplyEsimProfileResponse", "EsimsResponse"):
    data = S[name]["properties"]["data"]
    S[name]["properties"]["data"] = {"description": data["description"] + " Returned as plain JSON."}

json.dump(spec, open(OUT, "w"), indent=2, ensure_ascii=False)
print("written", OUT)
