#!/usr/bin/env bash

set -u

if [[ "$#" -ne 1 ]]; then
    printf 'Usage: %s <target-directory>\n' "$0" >&2
    exit 1
fi

TARGET_DIR="$1"

if mkdir -p "$TARGET_DIR"/{logs,config,backups}; then
    printf 'SUCCESS: Workspace initialized at %s\n' "$TARGET_DIR"
else
    printf 'ERROR: Could not initialize workspace at %s\n' "$TARGET_DIR" >&2
    exit 1
fi
