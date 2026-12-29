#!/usr/bin/env bash

set -euo pipefail

validate_environment() {
    if [[ "$#" -ne 1 ]]; then
        printf 'ERROR: Expected exactly 1 argument.\n' >&2
        return 2
    fi

    local environment="$1"

    if [[ -z "$environment" ]]; then
        printf 'ERROR: Environment cannot be empty.\n' >&2
        return 2
    fi

    if [[ "$environment" == "production" ]]; then
        printf 'Environment accepted\n'
        return 0
    fi

    printf 'ERROR: Unsupported environment: %s\n' "$environment" >&2
    return 1
}

# Key distinction:
# - "${1-}" passes a single argument (empty string if unset), hiding missing vs. extra arguments.
# - "$@" forwards all original arguments so the function can validate the exact count via $#.

if OUTPUT=$(validate_environment "$@"); then
    STATUS=0
    printf 'Captured output: %s\n' "$OUTPUT"
    printf 'Function exit status: %s\n' "$STATUS"
else
    STATUS=$?
    printf 'Validation failed.\n'
    printf 'Function exit status: %s\n' "$STATUS"
fi
