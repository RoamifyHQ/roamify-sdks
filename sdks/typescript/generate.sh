#!/usr/bin/env bash
# Regenerates src/generated/ (models + fetch APIs) from spec/openapi.json.
# Normally run through scripts/generate.sh, which sets ROOT and OPENAPI_GENERATOR_JAR
# (and downloads the jar). Standalone: bash sdks/typescript/generate.sh
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="${ROOT:-$(cd "$HERE/../.." && pwd)}"
OPENAPI_GENERATOR_JAR="${OPENAPI_GENERATOR_JAR:-$ROOT/.cache/openapi-generator-cli-7.17.0.jar}"
if [ ! -f "$OPENAPI_GENERATOR_JAR" ]; then
  echo "openapi-generator-cli 7.17.0 not found at $OPENAPI_GENERATOR_JAR." >&2
  echo "Run scripts/generate.sh typescript (it downloads the jar) or set OPENAPI_GENERATOR_JAR." >&2
  exit 1
fi
OUT="$HERE/src/generated"
# Start clean so a removed operation or model does not linger.
rm -rf "$OUT/apis" "$OUT/models" "$OUT/runtime.ts" "$OUT/index.ts" "$OUT/.openapi-generator"
java -jar "$OPENAPI_GENERATOR_JAR" generate \
  -g typescript-fetch \
  -i "$ROOT/spec/openapi.json" \
  -o "$OUT" \
  --global-property apiDocs=false,modelDocs=false,apiTests=false,modelTests=false \
  --additional-properties=supportsES6=true,withoutRuntimeChecks=true,importFileExtension=.js,useSingleRequestParameter=true,enumPropertyNaming=PascalCase \
  > /dev/null
rm -rf "$OUT/docs"
echo "typescript: generated $(find "$OUT" -name '*.ts' | wc -l | tr -d ' ') files in $OUT"
