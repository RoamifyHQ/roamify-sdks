<?php
// Hand-written (see .openapi-generator-ignore).

declare(strict_types=1);

namespace Roamify;

/** The request timed out before an answer arrived; also an ApiConnectionException. Still a RoamifyException, with the same fields. */
class ApiTimeoutException extends ApiConnectionException
{
}
