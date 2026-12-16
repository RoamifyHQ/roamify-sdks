#!/usr/bin/env bash
# Regenerates the models of the .NET SDK from spec/openapi.json (openapi-generator `csharp`, library `generichost`).
# Only src/Roamify/Model/ and a few helpers in src/Roamify/Client/ are generated; everything listed in
# .openapi-generator-ignore is hand-written and never overwritten.
# Untyped schemas (the `data` of esims.apply and esims.list) map to JsonElement: with the default `Object`
# the generated getter returns the boxed Option<T> wrapper instead of the value.
# Usually run through scripts/generate.sh, which sets ROOT and OPENAPI_GENERATOR_JAR.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="${ROOT:-$(cd "$HERE/../.." && pwd)}"
OPENAPI_GENERATOR_JAR="${OPENAPI_GENERATOR_JAR:-$ROOT/.cache/openapi-generator-cli-7.17.0.jar}"
if [ ! -f "$OPENAPI_GENERATOR_JAR" ]; then
  echo "openapi-generator-cli jar not found at $OPENAPI_GENERATOR_JAR" >&2
  echo "Run scripts/generate.sh dotnet from the repository root (it downloads the jar), or set OPENAPI_GENERATOR_JAR." >&2
  exit 1
fi

# Drop the previous models so a schema removed from the spec does not leave a stale file behind.
rm -rf "$HERE/src/Roamify/Model"

java -jar "$OPENAPI_GENERATOR_JAR" generate \
  -g csharp \
  --library generichost \
  -i "$ROOT/spec/openapi.json" \
  -o "$HERE" \
  --ignore-file-override "$HERE/.openapi-generator-ignore" \
  --type-mappings=AnyType=JsonElement \
  --additional-properties=packageName=Roamify,packageVersion=0.2.0,targetFramework=net8.0,sourceFolder=src,nullableReferenceTypes=true,useDateTimeOffset=true,validatable=false,equatable=false,disallowAdditionalPropertiesIfNotPresent=false,optionalAssemblyInfo=false,hideGenerationTimestamp=true,apiName=RoamifyApi
