#!/usr/bin/env bash

set -euo pipefail

REPLICAS=3
MIN_REPLICAS=2
MAX_REPLICAS=5

printf 'Validating replica configuration...\n\n'

if [[ "$REPLICAS" -lt "$MIN_REPLICAS" ]]; then
    printf 'ERROR: Insufficient replicas.\n' >&2
    exit 1

elif [[ "$REPLICAS" -gt "$MAX_REPLICAS" ]]; then
    printf 'ERROR: Replica limit exceeded.\n' >&2
    exit 1

else
    printf 'Replica configuration is valid.\n'
    printf 'Configured replicas: %s\n' "$REPLICAS"
fi
