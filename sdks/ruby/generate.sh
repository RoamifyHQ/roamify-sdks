#!/usr/bin/env bash
# Regenerates the generated part of the Ruby SDK (the models under lib/roamify/models) from spec/openapi.json.
# The client (transport, resources, errors, retries, webhooks) is hand-written and listed in
# .openapi-generator-ignore, as are the generator's own API classes and Faraday client, which this gem does not ship.
# Normally run through scripts/generate.sh, which sets ROOT and OPENAPI_GENERATOR_JAR.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="${ROOT:-$(cd "$HERE/../.." && pwd)}"
OPENAPI_GENERATOR_JAR="${OPENAPI_GENERATOR_JAR:-$ROOT/.cache/openapi-generator-cli-7.17.0.jar}"
if [ ! -f "$OPENAPI_GENERATOR_JAR" ]; then
  echo "openapi-generator-cli not found at $OPENAPI_GENERATOR_JAR; run scripts/generate.sh ruby (it downloads it)" >&2
  exit 1
fi

# Drop generated models first so a removed schema does not leave a stale file behind.
rm -rf "$HERE/lib/roamify/models"

java -jar "$OPENAPI_GENERATOR_JAR" generate \
  -i "$ROOT/spec/openapi.json" \
  -g ruby \
  -o "$HERE" \
  --additional-properties=gemName=roamify,moduleName=Roamify,gemVersion=0.1.0,library=faraday,gemRequiredRubyVersion='>= 3.0',gemLicense=MIT \
  --global-property apiTests=false,modelTests=false,apiDocs=false,modelDocs=false
