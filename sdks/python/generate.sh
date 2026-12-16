#!/usr/bin/env bash
# Regenerates roamify/_generated/ (pydantic v2 models, API classes, ApiClient) from spec/openapi.json.
# Normally run through scripts/generate.sh, which sets ROOT and OPENAPI_GENERATOR_JAR
# (and downloads the jar). Standalone: bash sdks/python/generate.sh
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="${ROOT:-$(cd "$HERE/../.." && pwd)}"
OPENAPI_GENERATOR_JAR="${OPENAPI_GENERATOR_JAR:-$ROOT/.cache/openapi-generator-cli-7.17.0.jar}"
if [ ! -f "$OPENAPI_GENERATOR_JAR" ]; then
  echo "openapi-generator-cli 7.17.0 not found at $OPENAPI_GENERATOR_JAR." >&2
  echo "Run scripts/generate.sh python (it downloads the jar) or set OPENAPI_GENERATOR_JAR." >&2
  exit 1
fi
# Start clean so a removed operation or model does not linger.
rm -rf "$HERE/roamify/_generated" "$HERE/.openapi-generator"
java -jar "$OPENAPI_GENERATOR_JAR" generate \
  -g python \
  -i "$ROOT/spec/openapi.json" \
  -o "$HERE" \
  --ignore-file-override "$HERE/.openapi-generator-ignore" \
  --global-property apiDocs=false,modelDocs=false,apiTests=false,modelTests=false \
  --additional-properties=packageName=roamify._generated,projectName=roamify,packageVersion=0.2.0,library=urllib3 \
  > /dev/null
echo "python: generated $(find "$HERE/roamify/_generated" -name '*.py' | wc -l | tr -d ' ') files in $HERE/roamify/_generated"
