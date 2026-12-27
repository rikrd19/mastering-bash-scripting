#!/usr/bin/env bash

set -euo pipefail

VERSION="2.5.1"

if [[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    printf 'Valid version format: %s\n' "$VERSION"
else
    printf 'ERROR: Invalid version format: %s\n' "$VERSION" >&2
    exit 1
fi