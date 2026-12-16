<?php
// Hand-written (see .openapi-generator-ignore).

declare(strict_types=1);

namespace Roamify;

/** No answer arrived (a network error): getStatus() is null, getCode() is 0 and getPrevious() is the original error. Still a RoamifyException, with the same fields. */
class ApiConnectionException extends RoamifyException
{
}
