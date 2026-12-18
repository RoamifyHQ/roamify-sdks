# Publishing the SDKs

All eight SDKs share one version number and are released together, with one command run from an
up-to-date, clean `main`:

```bash
scripts/release.sh 0.2.0
```

1. It writes `0.2.0` everywhere the version appears (`scripts/version.py set 0.2.0`: package files,
   version constants, generator options, tests, READMEs) and turns the `## Unreleased` heading of each
   SDK's `CHANGELOG.md` into `## 0.2.0 (<date>)`.
2. It shows how many files changed and asks. On yes it commits `Release 0.2.0` and pushes it to
   `main`. That push needs someone who may bypass the `main` ruleset (an admin), as for any direct
   push to `main`.
3. It starts the **Release** workflow (`.github/workflows/release.yml`) for exactly that commit and
   follows it to the end. The workflow runs every SDK's CI workflow on the commit. Only when all of
   them pass does it tag the commit (`release/v0.2.0`, and `sdks/<sdk>/v0.2.0` for each SDK, all in
   one push) and then put each SDK on its registry. The run's summary lists every package with a
   link.
4. npm only stages the TypeScript SDK. A maintainer approves it under Staged Packages on npmjs.com,
   with two-factor, and only then is it on npm. While it waits, the script ends with this reminder.

The version is a plain `X.Y.Z`, higher than the current one (`python3 scripts/version.py show`).
Add `--yes` to skip the question.

## Release notes

While you work, write the changes of an SDK under a `## Unreleased` heading at the top of its
`CHANGELOG.md`. At release time that heading gets the version and the date. A changelog without one
gets an entry saying the SDK has no changes in this version; the script names those SDKs before it
asks, so you can still stop and write the notes.

## When a release stops half way

If a test fails, nothing is published and no tag is set. Fix `main` and run the same command again:
it releases `main` as it is then.

If a registry fails (an outage, an expired token), fix the cause and run the same command again.
`main` already carries the version, so the command only starts the workflow, which asks each
registry whether it already has the version and publishes only the missing packages. Every SDK of a
version is built from the same commit: the tags of the version, set before anything is published,
name it, and every later run of the version releases that commit, whatever has reached `main`
since. So when the fix needs a change in an SDK, release the next version (`0.2.1`) instead. A fix
to `release.yml` itself does reach a later run of the same version: merge it into `main` and run
the command again. (`release-dart.yml` is the exception. It runs from the tag, so a fix to it needs
the next version.) For a passing hiccup, "Re-run failed jobs" on the run works too.

The tags say which commit is version `0.2.0`, not that a registry has it: the registries
themselves answer that. The workflow pushes all nine tags at once, before it publishes, because
GitHub lets a workflow tag a commit only while the workflow files of that commit are the ones on
`main`. That holds when the release starts, as the command has just pushed the commit to `main`. If
a workflow file changes on `main` in the minutes the tests take, GitHub refuses the tags and the
run stops with nothing published. Run the command again then. As with a failed test, no tag is set,
so the new run releases `main` as it is now, with whatever has reached it since; the command says
so before it starts. To release exactly the first commit instead, an admin first sets the tags by
hand, with the `git push` command that the failed run's summary gives.

npm shows a staged version only after its approval, and the workflow cannot ask npm what is staged
(the short-lived token of trusted publishing may not list it). So the run that stages a version
sets the commit status `release/npm-staged` on the release commit, and a later run that finds it
does not stage the version again. Two cases need a hand:

- The staged version is gone without being approved (rejected or expired). Take the mark back,
  then run the command again to stage it anew:

  ```bash
  gh api repos/RoamifyHQ/roamify-sdks/statuses/$(git rev-parse 'release/v0.2.0^{commit}') \
    -f context=release/npm-staged -f state=failure -f description="The staged version is gone"
  ```

- A run staged the version but could not set the status (it warns about that). The next run then
  fails at npm, which refuses a version that is staged already: approve the staged version on
  npmjs.com, then run the command again.

A `v0.2.0` tag in RoamifyHQ/roamify-php counts as published only when it holds `sdks/php` of the
release commit; any other content stops the PHP job.

The workflow can also be started by hand from the Actions tab (Release > Run workflow, with the
version) once `main` carries that version.

## One-time setup per registry

Secrets go in this repository's Settings > Secrets and variables > Actions (or on the `release`
environment). The trusted publishers below name the workflow file `release.yml` and the environment
`release`; renaming either breaks them.

| SDK | Registry | Package | One-time setup |
| --- | --- | --- | --- |
| Go | pkg.go.dev | `github.com/RoamifyHQ/roamify-sdks/sdks/go` | None. The tag is the release. |
| TypeScript | npm | `@roamify/sdk` | The `roamify` organization on npmjs.com owns the `@roamify` scope. The first version was published by hand (`npm publish --access public` in `sdks/typescript`). Later versions use npm trusted publishing: the package's settings trust `release.yml` in the `release` environment, so no token is stored. The workflow stages each version, and a maintainer approves it under Staged Packages on npmjs.com, with two-factor. |
| Python | PyPI | `roamify` | On pypi.org, Account settings > Publishing > add a pending publisher: owner `RoamifyHQ`, repository `roamify-sdks`, workflow `release.yml`, environment `release`. No token needed. |
| Ruby | RubyGems | `roamify` | Trusted publishing, no secret. Turn on MFA on the rubygems.org account, because the gem requires it. Before the first release, add a pending trusted publisher on rubygems.org (Settings, Pending Trusted Publishers): gem `roamify`, owner `RoamifyHQ`, repository `roamify-sdks`, workflow `release.yml`, environment `release`. The first push also needs that account's ID as the action's `owner` input (shown on the same page); later pushes don't. |
| .NET | NuGet | `Roamify` | Trusted publishing: a policy on nuget.org, owned by the Roamify organization, trusts `release.yml` in the `release` environment. No API key is stored. The workflow logs in as the NuGet user named in the step. |
| Java | Maven Central | `com.getroamify:roamify-sdk` | On central.sonatype.com, add the namespace `com.getroamify` and verify it with the DNS TXT record it gives you on getroamify.com. Generate a user token and save it as `MAVEN_CENTRAL_USERNAME` and `MAVEN_CENTRAL_PASSWORD`. Create a GPG key, publish its public key to keyserver.ubuntu.com, and save the armored private key as `MAVEN_GPG_PRIVATE_KEY` and its passphrase as `MAVEN_GPG_PASSPHRASE`. Until `MAVEN_CENTRAL_USERNAME` exists, the Release workflow skips Java with a warning. |
| PHP | Packagist | `roamify/sdk` | Packagist needs `composer.json` at a repository root, so the workflow copies `sdks/php` into **RoamifyHQ/roamify-php**. Create that repository (public, empty), make a fine-grained token with Contents read and write on it, and save it as `PHP_SPLIT_TOKEN`. After the first release, submit `https://github.com/RoamifyHQ/roamify-php` on packagist.org; Packagist then picks up later tags by itself. |
| Dart | pub.dev | `roamify` | pub.dev takes the first version of a package only from a person, so 0.1.0 was published by hand (`dart pub publish` in `sdks/dart`). For later versions, an uploader opens the package's Admin tab on pub.dev, enables automated publishing from GitHub Actions with repository `RoamifyHQ/roamify-sdks` and tag pattern `sdks/dart/v{{version}}`, allows `workflow_dispatch` events, and requires the environment `release`. No token is stored. |

How Dart is published: pub.dev accepts a publish from GitHub Actions only from a run whose ref is a
tag matching the tag pattern. So the Release workflow starts `.github/workflows/release-dart.yml`
on the tag `sdks/dart/v<version>`, which it has pushed with the other tags, and waits for its
result. That workflow publishes only the commit that the Release workflow tagged
`release/v<version>`, and only when it is on `main` and carries the version.

Two repository settings guard the release:

- The `release` environment (Settings > Environments) allows only the branch `main` and the tags
  `sdks/dart/v*`. The trusted publishers check the workflow file and the environment, not the
  branch, so without this rule a changed `release.yml` on any branch could publish.
- The ruleset "Release tags" (Settings > Rules) lets only admins move or delete the tags
  `sdks/*/v*` and `release/v*`. Anyone with write access can still create one, because the workflow
  creates them with its own token, and GitHub cannot exempt that token from a ruleset. The checks in
  the workflows cover a tag made by hand: both release only a commit on `main` that carries the
  version, and Dart only the commit tagged `release/v<version>`. Go is the exception: its tag is
  the release, so a `sdks/go/v*` tag made by hand is a Go version at once. Likewise anyone with
  write access can set the `release/npm-staged` status; that can only make a run skip the staging
  on npm or try it again, never publish anything.

The Go module proxy caches every version for good, and npm, PyPI, RubyGems, NuGet, Maven Central and
pub.dev do not let a version be uploaded twice. A published version cannot be replaced, only
followed by a new one.
