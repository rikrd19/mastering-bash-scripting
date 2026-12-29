#!/usr/bin/env bash

set -euo pipefail

validate_environment() {
    local environment="$1"

    if [[ "$environment" == "production" ]]; then
        printf 'Environment accepted\n'
        return 0
    fi

    printf 'Environment rejected\n' >&2
    return 1
}

if OUTPUT=$(validate_environment "production"); then
    STATUS=$?

    printf 'Captured output: %s\n' "$OUTPUT"
    printf 'Function exit status: %s\n' "$STATUS"
fi
