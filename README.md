<p align="center">
  <img alt="Roamify" src="brand/readme-lockup-light.svg#gh-light-mode-only" width="280" />
  <img alt="Roamify" src="brand/readme-lockup-dark.svg#gh-dark-mode-only" width="280" />
</p>

<h1 align="center">Roamify SDKs</h1>

<p align="center">
  Official client libraries for the Roamify Partner API<br />
  eSIM catalog · orders · usage · vouchers · refunds · travel insurance · rates · affiliates
</p>

<p align="center">
  <a href="https://docs.getroamify.com">Docs</a>
  ·
  <a href="https://docs.getroamify.com/sdks/overview/">SDK guides</a>
  ·
  <a href="https://partner.getroamify.com">Partner Portal</a>
  ·
  <a href="https://www.getroamify.com">Website</a>
  ·
  <a href="https://github.com/RoamifyHQ">GitHub</a>
</p>

Official client libraries for the [Roamify partner API](https://docs.getroamify.com): eSIM catalog and
orders, eSIM profiles and usage, balance, vouchers, refunds, travel insurance, exchange rates and affiliate
packages. Every SDK covers the same 42 operations with the same names, and switches between the
Development and Production environments with one setting.

| Language | Package | Registry | Folder |
|---|---|---|---|
| TypeScript and JavaScript | `@roamify/sdk` | [npm](https://www.npmjs.com/package/@roamify/sdk) | [sdks/typescript](sdks/typescript) |
| Python | `roamify` | [PyPI](https://pypi.org/project/roamify/) | [sdks/python](sdks/python) |
| Go | `github.com/RoamifyHQ/roamify-sdks/sdks/go` | [pkg.go.dev](https://pkg.go.dev/github.com/RoamifyHQ/roamify-sdks/sdks/go) | [sdks/go](sdks/go) |
| PHP | `roamify/sdk` | [Packagist](https://packagist.org/packages/roamify/sdk) | [sdks/php](sdks/php) |
| Java | `com.getroamify:roamify-sdk` | [Maven Central](https://central.sonatype.com/artifact/com.getroamify/roamify-sdk) | [sdks/java](sdks/java) |
| .NET | `Roamify` | [NuGet](https://www.nuget.org/packages/Roamify/) | [sdks/dotnet](sdks/dotnet) |
| Dart | `roamify` | [pub.dev](https://pub.dev/packages/roamify) | [sdks/dart](sdks/dart) |
| Ruby | `roamify` | [RubyGems](https://rubygems.org/gems/roamify) | [sdks/ruby](sdks/ruby) |

Version `0.2.0`. Each SDK's README shows how to install it from its registry.
[PUBLISHING.md](PUBLISHING.md) covers releases.

## Environments

| Environment | Base URL |
|---|---|
| Production (default) | `https://api.getroamify.com` |
| Development | `https://api-dev.getroamify.com` |

Authenticate with the access token from the [Partner Portal](https://partner.getroamify.com/sign-in)
(called API Key there). A token works only in the environment that issued it. Every SDK reads
`ROAMIFY_API_KEY` when no key is passed, and accepts a `baseUrl` override for a proxy or a mock server.

```ts
import { Roamify } from '@roamify/sdk';

const roamify = new Roamify({ environment: 'development' }); // key from ROAMIFY_API_KEY
const catalog = await roamify.esims.listPackages({ countryCode: 'JP' });
```

```python
from roamify import Roamify

roamify = Roamify(environment="development")
catalog = roamify.esims.list_packages(country_code="JP")
```

## What every SDK does

- One client with nine resources: `health`, `esims`, `orders`, `balance`, `vouchers`, `refunds`,
  `insurance`, `rates` and `affiliate` ([spec/names.json](spec/names.json) lists every method).
- Sends `Authorization: Bearer <token>` on every request.
- Returns the API's whole answer as a typed model; unknown fields never break decoding.
- Raises one error type with the HTTP `status`, `message`, refund `code` and the raw `body`.
- Opt-in retries (`maxRetries`, off by default): `429` for any request; network errors and `5xx` only
  for `GET`. A `POST` that failed with a `5xx` or a network error is never sent again, because it could
  create a second order. Send a `referenceId` and look the order up instead, as the
  [retries guide](https://docs.getroamify.com/guides/retries-and-idempotency) explains.
- Verifies the `X-Roamify-Signature` header of a [webhook](https://docs.getroamify.com/webhooks/verification).

## Repository layout

```
spec/openapi.source.json   the spec published with the docs (RoamifyHQ/roamify-docs, public/openapi.json)
spec/openapi.json          generator input, built from it by scripts/build_spec.py
spec/CHANGES.md            what build_spec.py corrects, and why
spec/names.json            resource and method name of every operation
sdks/<language>/           each SDK: generated models + a hand-written client, tests, README
scripts/generate.sh        regenerates every SDK with openapi-generator 7.17.0
examples/                  a read-only smoke test against Development
```

To change the SDKs after an API change: update `spec/openapi.source.json` from the docs repository,
adjust `scripts/build_spec.py` if needed, run `scripts/generate.sh`, then run each SDK's tests. The
contract every client follows is in [AGENTS.md](AGENTS.md).

## License

MIT
