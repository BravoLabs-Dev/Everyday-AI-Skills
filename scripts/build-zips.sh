#!/usr/bin/env bash
# Builds one ZIP per skill into dist/ and writes dist/SHA256SUMS.
# Each ZIP contains a single top-level folder named after the skill,
# which is the layout that Claude's skill upload expects.
# Usage: bash scripts/build-zips.sh
set -eu
cd "$(dirname "$0")/.."

bash scripts/validate.sh

rm -rf dist
mkdir -p dist

for dir in skills/*/; do
  name="$(basename "$dir")"
  (cd skills && zip -r -X -q "../dist/${name}.zip" "$name" -x '*.DS_Store')
  echo "Built dist/${name}.zip"
done

(cd dist && sha256sum ./*.zip | sed 's# \./# #' > SHA256SUMS)
echo "Wrote dist/SHA256SUMS"
