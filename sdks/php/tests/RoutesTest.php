<?php

declare(strict_types=1);

namespace Roamify\Tests;

/**
 * Every entry of spec/names.json calls the right method and path. Driven by ../../spec, so a new operation fails here
 * until its method exists.
 */
final class RoutesTest extends TestCase
{
    private const PATH_VALUE = 'a b/ü?#';
    private const TEXT_VALUE = 'x y&z=1';

    /** @return array<string, mixed> */
    private static function spec(string $name): array
    {
        $file = dirname(__DIR__, 3) . '/spec/' . $name;
        self::assertFileExists($file);
        return json_decode((string) file_get_contents($file), true, 512, JSON_THROW_ON_ERROR);
    }

    public function testEveryOperationCallsItsRoute(): void
    {
        $names = self::spec('names.json')['resources'];
        $openapi = self::spec('openapi.json');
        $operations = [];
        foreach ($openapi['paths'] as $path => $item) {
            foreach ($item as $method => $op) {
                if (is_array($op) && isset($op['operationId'])) {
                    $operations[$op['operationId']] = [strtoupper($method), $path, $op];
                }
            }
        }
        self::assertCount(42, $operations);

        $roamify = $this->client(array_fill(0, count($operations), self::json(200, ['status' => 'success'])));
        $checked = 0;
        foreach ($names as $resourceName => $methods) {
            self::assertTrue(property_exists($roamify, $resourceName), "Roamify has no resource {$resourceName}");
            $resource = $roamify->{$resourceName};
            $public = array_values(array_filter(
                array_map(fn (\ReflectionMethod $m) => $m->getName(), (new \ReflectionClass($resource))->getMethods(\ReflectionMethod::IS_PUBLIC)),
                fn (string $name) => $name !== '__construct'
            ));
            $expected = array_keys($methods);
            sort($public);
            sort($expected);
            self::assertSame($expected, $public, "methods of {$resourceName}");

            foreach ($methods as $methodName => $operationId) {
                self::assertArrayHasKey($operationId, $operations, "operation {$operationId} is not in the spec");
                [$httpMethod, $path, $op] = $operations[$operationId];
                $where = "{$resourceName}->{$methodName} ({$operationId})";

                $args = [];
                $expectedQuery = [];
                $expectedPath = $path;
                foreach ($op['parameters'] ?? [] as $p) {
                    if ($p['in'] === 'path') {
                        $args[$p['name']] = self::PATH_VALUE;
                        $expectedPath = str_replace('{' . $p['name'] . '}', rawurlencode(self::PATH_VALUE), $expectedPath);
                        continue;
                    }
                    $type = $p['schema']['type'] ?? 'string';
                    [$value, $wire] = match ($type) {
                        'integer' => [7, '7'],
                        'number' => [1.5, '1.5'],
                        'boolean' => [true, 'true'],
                        default => isset($p['schema']['enum']) ? [$p['schema']['enum'][0], rawurlencode($p['schema']['enum'][0])] : [self::TEXT_VALUE, rawurlencode(self::TEXT_VALUE)],
                    };
                    $args['query'][$p['name']] = $value;
                    $expectedQuery[] = $p['name'] . '=' . $wire;
                }
                if (isset($op['requestBody'])) {
                    $args['body'] = ['probe' => true];
                }

                $before = count($this->history);
                $resource->{$methodName}(...$args);
                self::assertCount($before + 1, $this->history, $where);
                $request = $this->lastRequest();
                self::assertSame($httpMethod, $request->getMethod(), $where);
                self::assertSame($expectedPath, $request->getUri()->getPath(), $where);
                self::assertSame(implode('&', $expectedQuery), $request->getUri()->getQuery(), $where);
                if (isset($op['requestBody'])) {
                    self::assertSame('{"probe":true}', (string) $request->getBody(), $where);
                }
                self::assertSame('Bearer test-key', $request->getHeaderLine('Authorization'), $where);
                $checked++;
            }
        }
        self::assertSame(count($operations), $checked, 'names.json must cover every operation');
    }
}
