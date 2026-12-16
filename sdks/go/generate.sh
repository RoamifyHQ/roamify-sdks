#!/usr/bin/env bash
# Regenerates the generated part of the Go SDK (models and the low-level API services) from spec/openapi.json.
# Hand-written files are listed in .openapi-generator-ignore and are never overwritten.
# Normally run through scripts/generate.sh, which sets ROOT and OPENAPI_GENERATOR_JAR.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="${ROOT:-$(cd "$HERE/../.." && pwd)}"
OPENAPI_GENERATOR_JAR="${OPENAPI_GENERATOR_JAR:-$ROOT/.cache/openapi-generator-cli-7.17.0.jar}"
if [ ! -f "$OPENAPI_GENERATOR_JAR" ]; then
  echo "openapi-generator-cli not found at $OPENAPI_GENERATOR_JAR; run scripts/generate.sh go (it downloads it)" >&2
  exit 1
fi

# Drop generated files first so a removed schema or tag does not leave a stale file behind.
find "$HERE" -maxdepth 1 \( -name 'api_*.go' -o -name 'model_*.go' \) -delete

java -jar "$OPENAPI_GENERATOR_JAR" generate \
  -i "$ROOT/spec/openapi.json" \
  -g go \
  -o "$HERE" \
  --package-name roamify \
  --additional-properties=packageVersion=0.2.0,enumClassPrefix=true,isGoSubmodule=true,withGoMod=false,generateInterfaces=false,disallowAdditionalPropertiesIfNotPresent=false \
  --type-mappings=number=float64 \
  --global-property apiTests=false,modelTests=false,apiDocs=false,modelDocs=false

if command -v gofmt >/dev/null 2>&1; then
  gofmt -w "$HERE"/*.go
fi
