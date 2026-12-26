#!/usr/bin/env bash

set -euo pipefail

APPLICATIONS=(
    "payment-api"
    "user-service"
    "notification-service"
)

deploy_applications() {
    local environment="$1"
    shift # Remove the first scalar argument so "$@" contains only array elements.

    local -a applications=("$@")

    printf 'Deployment environment: %s\n\n' "$environment"

    for application in "${applications[@]}"; do
        printf 'Deploying %s to %s\n' \
            "$application" "$environment"
    done

    printf '\nTotal applications: %s\n' "${#applications[@]}"
}

deploy_applications "production" "${APPLICATIONS[@]}"
