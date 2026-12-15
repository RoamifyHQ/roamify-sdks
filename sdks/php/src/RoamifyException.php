<?php
// Hand-written (see .openapi-generator-ignore).

declare(strict_types=1);

namespace Roamify;

use Psr\Http\Message\ResponseInterface;

/**
 * The one error every Roamify call throws: a non-2xx answer, a network error or an answer that could not be read.
 *
 * getCode() is the HTTP status (0 when there was no answer); the API's string code (for example REFUND_NOT_ELIGIBLE on
 * the refund endpoints) is getErrorCode().
 */
class RoamifyException extends \RuntimeException
{
    /**
     * @param array<string, string[]> $headers
     */
    public function __construct(
        string $message,
        private readonly ?int $status = null,
        private readonly ?string $errorCode = null,
        private readonly mixed $body = null,
        private readonly array $headers = [],
        ?\Throwable $previous = null,
    ) {
        parent::__construct($message, $status ?? 0, $previous);
    }

    /** The error read from a non-2xx answer: message from `message`, else `error`, else the HTTP reason. */
    public static function fromResponse(ResponseInterface $response, ?\Throwable $previous = null): self
    {
        $status = $response->getStatusCode();
        $text = (string) $response->getBody();
        $json = $text === '' ? null : json_decode($text, true);
        $body = is_array($json) ? $json : ($text === '' ? null : $text);

        $message = null;
        $code = null;
        if (is_array($json)) {
            foreach (['message', 'error'] as $field) {
                if (isset($json[$field]) && is_string($json[$field]) && $json[$field] !== '') {
                    $message = $json[$field];
                    break;
                }
            }
            if (isset($json['code']) && (is_string($json['code']) || is_int($json['code']))) {
                $code = (string) $json['code'];
            }
        }
        $message ??= $response->getReasonPhrase() !== '' ? $response->getReasonPhrase() : "HTTP {$status}";

        return new self($message, $status, $code, $body, $response->getHeaders(), $previous);
    }

    /** The HTTP status, or null when no answer came (network error). */
    public function getStatus(): ?int
    {
        return $this->status;
    }

    /** The API's error code, for example REFUND_NOT_ELIGIBLE; null when the answer has none. */
    public function getErrorCode(): ?string
    {
        return $this->errorCode;
    }

    /** The parsed JSON body (an array), the raw text when it is not JSON, or null. */
    public function getBody(): mixed
    {
        return $this->body;
    }

    /** @return array<string, string[]> the answer's headers */
    public function getHeaders(): array
    {
        return $this->headers;
    }
}
