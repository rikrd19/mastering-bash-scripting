#!/usr/bin/env bash

set -euo pipefail

if [[ "$#" -eq 0 ]]; then
    printf 'Usage: %s <arg1> [arg2 ...]\n' "${0##*/}" >&2
    exit 2
fi

printf 'Processing %d script argument(s)...\n' "$#"

for arg in "$@"; do
    printf 'Argument processed: %s\n' "$arg"
done
