<?php
// Hand-written (see .openapi-generator-ignore).

declare(strict_types=1);

namespace Roamify;

/** An answer with status 422 (for example REFUND_NOT_ELIGIBLE on the refund endpoints). Still a RoamifyException, with the same fields. */
class UnprocessableEntityException extends RoamifyException
{
}
