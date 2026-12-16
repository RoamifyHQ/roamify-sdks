#!/usr/bin/env bash
# Regenerates the generated part of the PHP SDK (src/Api, src/Model and the support classes) from spec/openapi.json.
# Hand-written files are listed in .openapi-generator-ignore and are never overwritten.
# Normally run through scripts/generate.sh, which sets ROOT and OPENAPI_GENERATOR_JAR.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="${ROOT:-$(cd "$HERE/../.." && pwd)}"
OPENAPI_GENERATOR_JAR="${OPENAPI_GENERATOR_JAR:-$ROOT/.cache/openapi-generator-cli-7.17.0.jar}"
if [ ! -f "$OPENAPI_GENERATOR_JAR" ]; then
  echo "openapi-generator-cli not found at $OPENAPI_GENERATOR_JAR. Run scripts/generate.sh php (it downloads the jar)." >&2
  exit 1
fi
OUT="$ROOT/sdks/php"
java -jar "$OPENAPI_GENERATOR_JAR" generate \
  -i "$ROOT/spec/openapi.json" \
  -g php \
  -o "$OUT" \
  --global-property apiTests=false,modelTests=false,apiDocs=false,modelDocs=false \
  --additional-properties=invokerPackage=Roamify,composerPackageName=roamify/sdk,artifactVersion=0.2.0,srcBasePath=src,variableNamingConvention=camelCase,hideGenerationTimestamp=true
