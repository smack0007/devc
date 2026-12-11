#!/bin/sh
set -eu

REPO_PATH=$(CDPATH= cd "$(dirname "$0")" && pwd)

exec docker build --tag __devc__ --file "$REPO_PATH/Dockerfile" "$REPO_PATH"
