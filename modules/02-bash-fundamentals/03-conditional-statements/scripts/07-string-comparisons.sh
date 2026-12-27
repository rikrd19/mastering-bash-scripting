#!/usr/bin/env bash

set -euo pipefail

APPLICATION="payment-api"
ENVIRONMENT="production"
VERSION=""

printf '\nValidating application configuration...\n\n'

if [[ -n "$APPLICATION" ]]; then
    printf 'APPLICATION: configured (%s)\n' "$APPLICATION"
else
    printf 'ERROR: APPLICATION is empty.\n' >&2
fi

if [[ -z "$VERSION" ]]; then
    printf 'ERROR: VERSION is empty.\n' >&2
else
    printf 'VERSION: configured (%s)\n' "$VERSION"
fi

if [[ "$ENVIRONMENT" == "production" ]]; then
    printf 'ENVIRONMENT: production\n'
fi

if [[ "$APPLICATION" != "user-service" ]]; then
    printf 'APPLICATION is not user-service.\n'
fi
