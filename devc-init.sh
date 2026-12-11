#!/bin/bash
set -euo pipefail

SCRIPT_PATH=$(CDPATH= cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/$(basename "${BASH_SOURCE[0]}")
REPO_ROOT=$(CDPATH= cd "$(dirname "$SCRIPT_PATH")" && pwd)

REPO_NAME=$(basename "$REPO_ROOT")
NEW_NAME=$(printf '%s' "$REPO_NAME" | tr '[:upper:]' '[:lower:]' |
  sed -E 's/[^a-z0-9._-]+/-/g; s/^[-._]+//; s/[-._]+$//')

if [ -z "$NEW_NAME" ]; then
  NEW_NAME="devcontainer"
fi

export NEW_NAME

find "$REPO_ROOT" -type f \
  -not -path "$REPO_ROOT/.git/*" \
  -not -path "$SCRIPT_PATH" \
  -print0 | 
while IFS= read -r -d '' file; do
  if LC_ALL=C grep -Iq '__devc__' "$file"; then
    sed -i '' 's/__devc__/'"$NEW_NAME"'/g' "$file"
  fi
done


