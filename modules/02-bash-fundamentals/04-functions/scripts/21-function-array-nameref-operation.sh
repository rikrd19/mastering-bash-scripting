#!/usr/bin/env bash

set -euo pipefail

manage_applications() {
    local array_name="$1"
    local -n applications_ref="$array_name"

    printf 'Initial application count: %s\n' "${#applications_ref[@]}"

    applications_ref+=("reporting-service")

    printf 'Updated application count: %s\n' "${#applications_ref[@]}"

    printf 'Applications:\n'

    for application in "${applications_ref[@]}"; do
        printf '  %s\n' "$application"
    done
}

APPLICATIONS=(
    "payment-api"
    "user-service"
)

manage_applications "APPLICATIONS"

printf '\nGlobal array after function execution:\n'

for application in "${APPLICATIONS[@]}"; do
    printf '  %s\n' "$application"
done
