#!/bin/bash
set -euo pipefail

SCRIPT_PATH=$(CDPATH= cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/$(basename "${BASH_SOURCE[0]}")

if git -C "$(dirname "$SCRIPT_PATH")" rev-parse --show-toplevel >/dev/null 2>&1; then
  REPO_ROOT=$(git -C "$(dirname "$SCRIPT_PATH")" rev-parse --show-toplevel)
else
  REPO_ROOT=$(CDPATH= cd "$(dirname "$SCRIPT_PATH")" && pwd)
fi

REPO_NAME=$(basename "$REPO_ROOT")
NEW_NAME=$(printf '%s' "$REPO_NAME" | tr '[:upper:]' '[:lower:]' |
  sed -E 's/[^a-z0-9._-]+/-/g; s/^[-._]+//; s/[-._]+$//')

if [ -z "$NEW_NAME" ]; then
  NEW_NAME="devcontainer"
fi

trap 'rm -f -- "$SCRIPT_PATH"' EXIT

export NEW_NAME

find "$REPO_ROOT" -type f \
  -not -path "$REPO_ROOT/.git/*" \
  -not -path "$SCRIPT_PATH" \
  -print0 |
while IFS= read -r -d '' file; do
  if LC_ALL=C grep -Iq 'devc' "$file"; then
    perl -0777 -pi -e 's/devc/$ENV{NEW_NAME}/g' "$file"
  fi
done

find "$REPO_ROOT" -depth \
  -not -path "$REPO_ROOT/.git" \
  -not -path "$REPO_ROOT/.git/*" \
  -print0 |
while IFS= read -r -d '' path; do
  [ "$path" = "$SCRIPT_PATH" ] && continue

  name=$(basename "$path")
  if [ "$name" != "devc" ] && [[ "$name" != devc-* ]]; then
    continue
  fi

  renamed_name=${name//devc/$NEW_NAME}
  directory=$(dirname "$path")
  mv -- "$path" "$directory/$renamed_name"
done
