#!/usr/bin/env bash

set -euo pipefail

ENVIRONMENTS=(
    "development"
    "staging"
    "production"
)

APPLICATIONS=(
    "payment-api"
    "user-service"
    "notification-service"
)

printf 'Starting deployment matrix...\n'

for environment in "${ENVIRONMENTS[@]}"; do

    printf '\nEnvironment: %s\n' "$environment"

    for application in "${APPLICATIONS[@]}"; do

        if [[ "$application" == "user-service" ]]; then
            printf 'Stopping application checks.\n'
            break 2
        fi

        printf 'Preparing %s for %s\n' \
            "$application" "$environment"

    done

done

printf '\nDeployment matrix completed.\n'
