<?php
// Hand-written (see .openapi-generator-ignore).

declare(strict_types=1);

namespace Roamify;

/** An answer with status 404 (other than "API key not found", which is an AuthenticationException). Still a RoamifyException, with the same fields. */
class NotFoundException extends RoamifyException
{
}
