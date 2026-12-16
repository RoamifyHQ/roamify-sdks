<?php
// Hand-written (see .openapi-generator-ignore).

declare(strict_types=1);

namespace Roamify;

/** An answer with status 409 (for example a reused referenceId). Still a RoamifyException, with the same fields. */
class ConflictException extends RoamifyException
{
}
