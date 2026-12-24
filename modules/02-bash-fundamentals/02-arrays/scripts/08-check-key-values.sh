#!/usr/bin/env bash

set -euo pipefail

declare -A DEPLOYMENT_CONFIG

DEPLOYMENT_CONFIG[APPLICATION]="payment-api"
DEPLOYMENT_CONFIG[REGION]=""
DEPLOYMENT_CONFIG[VERSION]="2.5.1"

for key in APPLICATION REGION ENVIRONMENT; do

    # Check whether the key exists (-v): omit '$' before the array name,
    # and use double quotes so '$key' expands safely.
    if [[ ! -v "DEPLOYMENT_CONFIG[$key]" ]]; then
        printf '%s: MISSING\n' "$key"

    # Check whether the key is defined but has an empty value.
    elif [[ -z "${DEPLOYMENT_CONFIG[$key]}" ]]; then
        printf '%s: EMPTY\n' "$key"

    else
        printf '%s: CONFIGURED (%s)\n' \
            "$key" "${DEPLOYMENT_CONFIG[$key]}"
    fi

done
