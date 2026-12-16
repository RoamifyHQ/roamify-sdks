"""Official Python client for the Roamify partner API.

from roamify import Roamify

roamify = Roamify()  # reads ROAMIFY_API_KEY
packages = roamify.esims.list_packages(country_code="JP")
"""

from ._client import DEVELOPMENT, ENVIRONMENTS, PRODUCTION, Roamify
from ._errors import (
    APIConnectionError,
    APITimeoutError,
    AuthenticationError,
    BadRequestError,
    ConflictError,
    InternalServerError,
    NotFoundError,
    PermissionDeniedError,
    RateLimitError,
    RoamifyError,
    UnprocessableEntityError,
)
from ._version import __version__
from .webhooks import WEBHOOK_SIGNATURE_HEADER, Webhooks

__all__ = [
    "Roamify",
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
    "Webhooks",
    "WEBHOOK_SIGNATURE_HEADER",
    "ENVIRONMENTS",
    "PRODUCTION",
    "DEVELOPMENT",
    "__version__",
]
