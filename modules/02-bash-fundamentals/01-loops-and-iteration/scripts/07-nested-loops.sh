#!/usr/bin/env bash

set -euo pipefail

APPLICATIONS=(
    "payment-api"
    "user-service"
)

ENVIRONMENTS=(
    "development"
    "staging"
    "production"
)

printf 'Starting deployment matrix...\n'

for environment in "${ENVIRONMENTS[@]}"; do

    printf '\nEnvironment: %s\n' "$environment"

    for application in "${APPLICATIONS[@]}"; do

        printf 'Preparing %s for %s\n' \
            "$application" "$environment"

    done

done

printf '\nDeployment matrix completed.\n'
