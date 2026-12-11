#!/usr/bin/env bash

REPO_PATH=$(CDPATH= cd "$(dirname "$0")" && pwd)
DEVCONTAINER_JSON="$REPO_PATH/.devcontainer/devcontainer.json"
WORKSPACE_FOLDER="/workspaces/__devc__"

echo "Starting dev container in '$REPO_PATH'..."
devcontainer up --workspace-folder "$REPO_PATH" || exit 1

HEX=$(printf '%s' "$REPO_PATH" | xxd -p | tr -d '\n')
exec code --folder-uri "vscode-remote://dev-container+${HEX}${WORKSPACE_FOLDER}"