#!/usr/bin/env bash
# Regenerates the models of the Dart SDK from spec/openapi.json (openapi-generator `dart`, native serialization).
# Generated: lib/api.dart and the files it includes (lib/model/, lib/api/, lib/auth/, lib/api_*.dart).
# Everything listed in .openapi-generator-ignore is hand-written and never overwritten.
# `Object` is declared a primitive so arrays of free-form objects (EsimEvents.data) decode with `.cast<Object>()`
# instead of the non-existent `Object.listFromJson`.
# Usually run through scripts/generate.sh, which sets ROOT and OPENAPI_GENERATOR_JAR.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="${ROOT:-$(cd "$HERE/../.." && pwd)}"
OPENAPI_GENERATOR_JAR="${OPENAPI_GENERATOR_JAR:-$ROOT/.cache/openapi-generator-cli-7.17.0.jar}"
if [ ! -f "$OPENAPI_GENERATOR_JAR" ]; then
  echo "openapi-generator-cli jar not found at $OPENAPI_GENERATOR_JAR" >&2
  echo "Run scripts/generate.sh dart from the repository root (it downloads the jar), or set OPENAPI_GENERATOR_JAR." >&2
  exit 1
fi

# Drop the previous generated code so a schema removed from the spec does not leave a stale file behind.
rm -rf "$HERE/lib/model" "$HERE/lib/api" "$HERE/lib/auth"

java -jar "$OPENAPI_GENERATOR_JAR" generate \
  -g dart \
  -i "$ROOT/spec/openapi.json" \
  -o "$HERE" \
  --ignore-file-override "$HERE/.openapi-generator-ignore" \
  --language-specific-primitives=Object \
  --additional-properties=pubName=roamify,pubVersion=0.1.0,pubLibrary=roamify.api,disallowAdditionalPropertiesIfNotPresent=false

