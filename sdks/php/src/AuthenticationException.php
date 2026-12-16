<?php
// Hand-written (see .openapi-generator-ignore).

declare(strict_types=1);

namespace Roamify;

/** An answer with status 401, or a 404 that says the API key was not found (an unknown access token). Still a RoamifyException, with the same fields. */
class AuthenticationException extends RoamifyException
{
}
