#!/usr/bin/env bash

set -euo pipefail

process_applications() {
    # Declare a local indexed array from the received arguments.
    local -a applications=("$@")

    printf 'Applications received: %s\n' "${#applications[@]}"

    for application in "${applications[@]}"; do
        printf 'Processing application: %s\n' "$application"
    done
}

APPLICATIONS=(
    "payment-api"
    "user-service"
    "notification service"
)

# Quoted "${APPLICATIONS[@]}" preserves each array element as a separate argument, including internal spaces.
process_applications "${APPLICATIONS[@]}"
