#!/usr/bin/env bash

set -euo pipefail

process_applications() {
    local -a applications=("$@")

    applications+=("reporting-service")

    printf 'Applications inside function:\n'

    for application in "${applications[@]}"; do
        printf '  %s\n' "$application"
    done
}

APPLICATIONS=(
    "payment-api"
    "user-service"
)

printf 'Original array before function: %s\n' "${#APPLICATIONS[@]}"

process_applications "${APPLICATIONS[@]}"

printf 'Original array after function: %s\n' "${#APPLICATIONS[@]}"

printf 'Original array contents:\n'

for application in "${APPLICATIONS[@]}"; do
    printf '  %s\n' "$application"
done

# Key takeaway: the function receives expanded elements by value into a new local
# array (local -a), appends 'reporting-service' to that copy, and discards it on return.
# The caller's global APPLICATIONS array remains unmodified (2 elements).
