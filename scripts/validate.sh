#!/usr/bin/env bash
# Checks that every skill folder has the required files and valid front matter.
# Usage: bash scripts/validate.sh
set -u
cd "$(dirname "$0")/.." || exit 1

errors=0
fail() { echo "  FAIL: $1"; errors=$((errors + 1)); }

for dir in skills/*/; do
  name="$(basename "$dir")"
  echo "Checking $name"

  for f in SKILL.md examples.md tests.md; do
    [ -f "$dir$f" ] || fail "missing $f"
  done
  [ -f "${dir}SKILL.md" ] || continue

  first_line="$(sed -n '1p' "${dir}SKILL.md")"
  [ "$first_line" = "---" ] || fail "SKILL.md must start with --- front matter"

  fm="$(awk 'NR==1 && $0=="---"{f=1; next} f && $0=="---"{exit} f{print}' "${dir}SKILL.md")"
  fm_name="$(printf '%s\n' "$fm" | sed -n 's/^name:[[:space:]]*//p')"
  fm_desc="$(printf '%s\n' "$fm" | sed -n 's/^description:[[:space:]]*//p')"

  [ "$fm_name" = "$name" ] || fail "front matter name '$fm_name' must equal folder name '$name'"
  printf '%s' "$fm_name" | grep -Eq '^[a-z0-9]+(-[a-z0-9]+)*$' || fail "name must be lowercase letters, digits, hyphens"
  [ -n "$fm_desc" ] || fail "description is empty"
  [ "${#fm_desc}" -le 1024 ] || fail "description is ${#fm_desc} characters (max 1024)"
  printf '%s' "$fm_desc" | grep -q '[<>]' && fail "description must not contain < or >"

  lines="$(wc -l < "${dir}SKILL.md")"
  [ "$lines" -le 500 ] || fail "SKILL.md has $lines lines (keep under 500)"

  # Linked local files must exist
  for link in $(grep -o '\]([^)#]*\.md)' "${dir}SKILL.md" | sed 's/^](//; s/)$//'); do
    case "$link" in http*) continue ;; esac
    [ -f "$dir$link" ] || fail "broken link in SKILL.md: $link"
  done
done

for f in README.md LICENSE CONTRIBUTING.md CHANGELOG.md; do
  [ -f "$f" ] || fail "missing $f at repository root"
done

if grep -rIl -e 'YOUR-USERNAME' -e 'YOUR_USERNAME' --exclude-dir=.git --exclude-dir=dist --exclude=validate.sh . | grep -q .; then
  fail "placeholder username still present"
fi

if [ "$errors" -eq 0 ]; then
  echo "All checks passed."
else
  echo "$errors problem(s) found."
  exit 1
fi
