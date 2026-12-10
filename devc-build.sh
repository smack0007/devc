#!/bin/sh
set -eu

REPO_PATH=$(CDPATH= cd "$(dirname "$0")" && pwd)

exec docker build --tag devc --file "$REPO_PATH/Dockerfile" "$REPO_PATH"
