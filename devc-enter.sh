#!/bin/sh
set -eu

REPO_PATH=$(CDPATH= cd "$(dirname "$0")" && pwd)

exec docker run --rm --interactive --tty \
  --volume "$REPO_PATH:/work" \
  --workdir /work \
  __devc__ \
  /bin/bash
