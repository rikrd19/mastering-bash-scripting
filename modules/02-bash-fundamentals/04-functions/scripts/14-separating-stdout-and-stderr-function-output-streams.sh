#!/usr/bin/env bash

set -euo pipefail

validate_application() {
    local application="${1:-}"

    if [[ -z "$application" ]]; then
        printf 'ERROR: Application name is required.\n' >&2
        return 1
    fi

    printf 'Application validation successful.\n'
}

main() {
    if ! validate_application "$@"; then
        return 1
    fi

    printf 'Continuing deployment workflow.\n'
}

main "payment-api"
