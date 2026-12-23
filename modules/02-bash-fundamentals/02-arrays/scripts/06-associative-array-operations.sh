#!/usr/bin/env bash

set -euo pipefail

declare -A DEPLOYMENT_CONFIG

DEPLOYMENT_CONFIG[APPLICATION]="payment-api"
DEPLOYMENT_CONFIG[ENVIRONMENT]="staging"
DEPLOYMENT_CONFIG[VERSION]="2.5.1"
DEPLOYMENT_CONFIG[REGION]="eu-west-1"

printf 'Initial configuration:\n'

for key in "${!DEPLOYMENT_CONFIG[@]}"; do
    printf '%s: %s\n' "$key" "${DEPLOYMENT_CONFIG[$key]}"
done

# Modify an existing entry.
DEPLOYMENT_CONFIG[ENVIRONMENT]="production"

# Add a new entry.
DEPLOYMENT_CONFIG[REPLICAS]="3"

printf '\nConfiguration after modifications:\n'

for key in "${!DEPLOYMENT_CONFIG[@]}"; do
    printf '%s: %s\n' "$key" "${DEPLOYMENT_CONFIG[$key]}"
done

# Remove an entry.
unset 'DEPLOYMENT_CONFIG[REGION]'

printf '\nConfiguration after removing REGION:\n'

for key in "${!DEPLOYMENT_CONFIG[@]}"; do
    printf '%s: %s\n' "$key" "${DEPLOYMENT_CONFIG[$key]}"
done

printf '\nTotal configuration entries: %s\n' \
    "${#DEPLOYMENT_CONFIG[@]}"
