#!/usr/bin/env bash

set -euo pipefail

validate_applications() {

    if [[ "$#" -ne 1 ]]; then
        printf 'ERROR: Expected one array name.\n' >&2
        return 2
    fi

    local array_name="$1"

    # Verify that the array variable is declared (works even when the array is empty).
    if ! declare -p "$array_name" &>/dev/null; then
        printf 'ERROR: Array not found: %s\n' "$array_name" >&2
        return 2
    fi

    local -n applications_ref="$array_name"

    if [[ "${#applications_ref[@]}" -eq 0 ]]; then
        printf 'ERROR: Application list cannot be empty.\n' >&2
        return 1
    fi

    local application
    local errors=0

    for application in "${applications_ref[@]}"; do
        if [[ -z "$application" ]]; then
            printf 'ERROR: Empty application name detected.\n' >&2
            errors=1
        fi
    done

    if [[ "$errors" -ne 0 ]]; then
        return 1
    fi

    printf 'Application validation successful.\n'
}


APPLICATIONS=(
    "payment-api"
    "user-service"
    "notification-service"
)

# Case A: empty array
# APPLICATIONS=()

# Case B: empty element in array
# APPLICATIONS=(
#     "payment-api"
#     ""
#     "user-service"
# )


if validate_applications "APPLICATIONS"; then
    printf 'Deployment configuration is valid.\n'
else
    printf 'Deployment configuration is invalid.\n'
    exit 1
fi
