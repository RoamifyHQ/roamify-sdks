#!/usr/bin/env bash
# Regenerates the generated part of every SDK (or the ones named) from spec/openapi.json.
# Hand-written files are protected by each SDK's .openapi-generator-ignore.
#
#   scripts/generate.sh                 # all SDKs
#   scripts/generate.sh python go       # some of them
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VERSION=7.17.0
if [ -z "${OPENAPI_GENERATOR_JAR:-}" ]; then
  OPENAPI_GENERATOR_JAR="$ROOT/.cache/openapi-generator-cli-$VERSION.jar"
  if [ ! -f "$OPENAPI_GENERATOR_JAR" ]; then
    mkdir -p "$ROOT/.cache"
    curl -fsSL -o "$OPENAPI_GENERATOR_JAR" \
      "https://repo1.maven.org/maven2/org/openapitools/openapi-generator-cli/$VERSION/openapi-generator-cli-$VERSION.jar"
  fi
fi
export OPENAPI_GENERATOR_JAR ROOT
LANGS=("$@")
[ ${#LANGS[@]} -eq 0 ] && LANGS=(typescript python go php java dotnet dart ruby)
python3 "$ROOT/scripts/build_spec.py"
for lang in "${LANGS[@]}"; do
  echo "== $lang"
  bash "$ROOT/sdks/$lang/generate.sh"
done
