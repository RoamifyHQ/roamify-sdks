# Publishing the SDKs

Every SDK except Dart is published by the **Release** workflow
(`.github/workflows/release.yml`): open the Actions tab, pick Release, choose
the SDK and press "Run workflow". It runs that SDK's tests, uploads the
package, and tags the commit `sdks/<sdk>/v<version>`. The version comes from
the SDK's own package file, so bump it there before the next release.

Each registry needs a one-time setup first. Secrets go in this repository's
Settings > Secrets and variables > Actions (or on the `release` environment).

| SDK | Registry | Package | One-time setup |
| --- | --- | --- | --- |
| Go | pkg.go.dev | `github.com/RoamifyHQ/roamify-sdks/sdks/go` | None. The tag is the release. |
| TypeScript | npm | `@roamify/sdk` | The `roamify` organization on npmjs.com owns the `@roamify` scope. The first version was published by hand (`npm publish --access public` in `sdks/typescript`). Later versions use npm trusted publishing: the package's settings trust `release.yml` in the `release` environment, so no token is stored. The workflow stages each version, and a maintainer approves it under Staged Packages on npmjs.com, with two-factor. |
| Python | PyPI | `roamify` | On pypi.org, Account settings > Publishing > add a pending publisher: owner `RoamifyHQ`, repository `roamify-sdks`, workflow `release.yml`, environment `release`. No token needed. |
| Ruby | RubyGems | `roamify` | Trusted publishing, no secret. Turn on MFA on the rubygems.org account, because the gem requires it. Before the first release, add a pending trusted publisher on rubygems.org (Settings, Pending Trusted Publishers): gem `roamify`, owner `RoamifyHQ`, repository `roamify-sdks`, workflow `release.yml`, environment `release`. The first push also needs that account's ID as the action's `owner` input (shown on the same page); later pushes don't. |
| .NET | NuGet | `Roamify` | Trusted publishing: a policy on nuget.org, owned by the Roamify organization, trusts `release.yml` in the `release` environment. No API key is stored. The workflow logs in as the NuGet user named in the step. |
| Java | Maven Central | `com.getroamify:roamify-sdk` | On central.sonatype.com, add the namespace `com.getroamify` and verify it with the DNS TXT record it gives you on getroamify.com. Generate a user token and save it as `MAVEN_CENTRAL_USERNAME` and `MAVEN_CENTRAL_PASSWORD`. Create a GPG key, publish its public key to keyserver.ubuntu.com, and save the armored private key as `MAVEN_GPG_PRIVATE_KEY` and its passphrase as `MAVEN_GPG_PASSPHRASE`. |
| PHP | Packagist | `roamify/sdk` | Packagist needs `composer.json` at a repository root, so the workflow copies `sdks/php` into **RoamifyHQ/roamify-php**. Create that repository (public, empty), make a fine-grained token with Contents read and write on it, and save it as `PHP_SPLIT_TOKEN`. After the first release, submit `https://github.com/RoamifyHQ/roamify-php` on packagist.org; Packagist then picks up later tags by itself. |
| Dart | pub.dev | `roamify` | pub.dev only takes the first version from a person, so publish 0.1.0 from your own machine: `cd sdks/dart && dart pub publish`. Later versions can be automated from the package's Admin tab on pub.dev. |

The Go module proxy caches every version for good, and npm, PyPI, RubyGems,
NuGet and Maven Central do not let a version be uploaded twice. Check the
version before you run a release.
