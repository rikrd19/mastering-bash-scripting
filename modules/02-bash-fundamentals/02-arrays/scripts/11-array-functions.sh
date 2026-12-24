#!/usr/bin/env bash

set -euo pipefail

APPLICATIONS=(
    "payment-api"
    "user-service"
    "notification-service"
)

print_applications() {
    # Reconstruct the passed elements into a local indexed array.
    local -a applications=("$@")

    printf 'Application inventory:\n'

    for application in "${applications[@]}"; do
        printf ' - %s\n' "$application"
    done

    printf 'Total applications: %s\n' "${#applications[@]}"
}

print_applications "${APPLICATIONS[@]}"
