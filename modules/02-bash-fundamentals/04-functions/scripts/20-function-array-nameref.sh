#!/usr/bin/env bash

set -euo pipefail

add_application() {
    local array_name="$1"  # Target array variable name (passed by reference)
    local application="$2" # Application value to append

    local -n applications_ref="$array_name"

    applications_ref+=("$application")
}

APPLICATIONS=(
    "payment-api"
    "user-service"
)

printf 'Original array before function: %s\n' "${#APPLICATIONS[@]}"

# Pass the array variable name ($1) and the new element ($2).
add_application "APPLICATIONS" "reporting-service"

printf 'Original array after function: %s\n' "${#APPLICATIONS[@]}"

printf 'Original array contents:\n'

for application in "${APPLICATIONS[@]}"; do
    printf '  %s\n' "$application"
done
