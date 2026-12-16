<?php
// Hand-written (see .openapi-generator-ignore).

declare(strict_types=1);

namespace Roamify;

/** An answer with status 400 (for example a validation error, or the instant order's 400 with a `recovery` body). Still a RoamifyException, with the same fields. */
class BadRequestException extends RoamifyException
{
}
