#!/usr/bin/env bash
# Releases all eight SDKs at one version, from an up-to-date, clean main:
#
#   scripts/release.sh 0.2.0          # shows the change and asks before it pushes
#   scripts/release.sh 0.2.0 --yes    # does not ask
#
# 1. Sets 0.2.0 everywhere the version appears (scripts/version.py set) and turns each SDK's
#    "## Unreleased" CHANGELOG heading into "## 0.2.0 (<date>)".
# 2. Commits "Release 0.2.0" and pushes it to main.
# 3. Starts the Release workflow (.github/workflows/release.yml) for exactly that commit and follows
#    it. The workflow tests every SDK on the commit, then tags the commit (release/v0.2.0 and
#    sdks/<sdk>/v0.2.0 for each SDK) and puts each SDK on its registry.
# 4. npm only stages the TypeScript SDK. It goes live once a maintainer approves it under Staged
#    Packages on npmjs.com (two-factor); the script ends with that reminder while it is pending.
#
# If a release stops, fix the cause and run the same command again: main already carries the
# version, so it only starts the workflow again. What that run releases depends on how far the
# first one got, because the workflow tags the commit before it publishes anything:
# - Tags set (a registry was down, a token expired): the run finishes the version on the tagged
#   commit, whatever has reached main since, and skips every package its registry already has.
# - No tag set (a test failed, or GitHub refused the tags): nothing is published yet, and the run
#   releases main as it is now. The script says which of the two it is before it starts.
#
# Needs git, python3 and the GitHub CLI, logged in (gh auth login) as someone who may push to main.
set -euo pipefail
cd "$(dirname "$0")/.."

die() { echo "release: $*" >&2; exit 1; }
usage="usage: scripts/release.sh X.Y.Z [--yes]"

[ $# -ge 1 ] && [ $# -le 2 ] || die "$usage"
version=$1
yes=false
case ${2:-} in
  "") ;;
  --yes) yes=true ;;
  *) die "$usage" ;;
esac
[[ $version =~ ^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$ ]] || die "$usage (a version such as 0.2.0)"

command -v gh >/dev/null || die "needs the GitHub CLI: brew install gh, then gh auth login"
gh auth status >/dev/null 2>&1 || die "log in to GitHub first: gh auth login"
[ "$(git branch --show-current)" = main ] || die "check out main first"
[ -z "$(git status --porcelain)" ] || die "commit or stash your changes first"
git fetch --quiet origin main
[ "$(git rev-parse HEAD)" = "$(git rev-parse origin/main)" ] || die "main is not the same as origin/main: pull (or push) first"

fields=(--field version="$version")
current=$(python3 scripts/version.py show)
if [ "$current" = "$version" ]; then
  # The tags of the version name the commit that a first run chose. Without any, no run got as far
  # as publishing, and this one chooses: main as it is now, pinned as on a first release.
  tagged=$(git ls-remote --tags origin "refs/tags/release/v$version" "refs/tags/sdks/*/v$version") \
    || die "could not read the tags of $version from origin"
  if [ -n "$tagged" ]; then
    echo "main already carries $version, and the version is tagged: starting the Release workflow again to finish it on the tagged commit (it skips what is already published)."
  else
    echo "main already carries $version, and nothing of it is tagged or published yet: releasing main as it is now ($(git rev-parse --short HEAD))."
    fields+=(--field commit="$(git rev-parse HEAD)")
  fi
else
  # Until the commit exists, any way out (an answer other than yes, an error, Ctrl-C) puts the
  # files back as they were. The tree was clean, so this undoes only the version change.
  undo() {
    [ -n "$(git status --porcelain)" ] || return 0
    git checkout --quiet -- .
    echo "release: the version change is undone; nothing was pushed" >&2
  }
  trap undo EXIT
  trap 'exit 130' INT TERM HUP
  python3 scripts/version.py set "$version"
  git --no-pager diff --stat | tail -n 1
  if ! $yes; then
    [ -t 0 ] || die "cannot ask (not a terminal): run again with --yes"
    read -r -p "Commit \"Release $version\", push it to main and publish all eight SDKs? [y/N] " answer
    [[ $answer == [yY]* ]] || die "stopped"
  fi
  git commit --quiet --all --message "Release $version"
  trap - EXIT INT TERM HUP
  git push --quiet origin HEAD:main \
    || die "the push failed, so \"Release $version\" is only on this machine: pull --rebase, push, then run this again"
  echo "Pushed \"Release $version\" ($(git rev-parse --short HEAD)) to main."
  # Release this commit, also when another one reaches main before the workflow starts.
  fields+=(--field commit="$(git rev-parse HEAD)")
fi

runs='[.[].databaseId]'
before=$(gh run list --workflow release.yml --limit 20 --json databaseId --jq "$runs")
gh workflow run release.yml --ref main "${fields[@]}"
run=
for _ in $(seq 30); do
  sleep 2
  run=$(gh run list --workflow release.yml --limit 20 --json databaseId --jq "$runs - $before | first // empty")
  [ -n "$run" ] && break
done
[ -n "$run" ] || die "started the Release workflow, but its run did not show up: look in the Actions tab"
echo "Release workflow: $(gh run view "$run" --json url --jq .url)"
echo "(Ctrl-C stops following it here; the release goes on.)"
gh run watch "$run" --exit-status --interval 10 || die "the release did not finish: see the run above"
npm=$(curl -sS -o /dev/null -w '%{http_code}' "https://registry.npmjs.org/@roamify%2fsdk/$version" 2>/dev/null || true)
if [ "$npm" = 200 ]; then
  echo "Released $version."
else
  echo "Released $version. One step left: approve @roamify/sdk $version under Staged Packages on npmjs.com (two-factor)."
fi
