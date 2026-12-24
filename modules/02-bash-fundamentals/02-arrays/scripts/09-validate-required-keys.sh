#!/usr/bin/env bash

set -euo pipefail

declare -A DEPLOYMENT_CONFIG

DEPLOYMENT_CONFIG[APPLICATION]="payment-api"
DEPLOYMENT_CONFIG[ENVIRONMENT]="production"
DEPLOYMENT_CONFIG[VERSION]="2.5.1"
# DEPLOYMENT_CONFIG[REGION]=""

# Assign a non-empty value (or comment out / leave empty) to test validation paths.
DEPLOYMENT_CONFIG[REGION]="eu-west-1"

validate_required_keys() {
    local required_keys=(
        "APPLICATION"
        "ENVIRONMENT"
        "VERSION"
        "REGION"
    )

    local key
    local validation_failed=false

    printf 'Validating deployment configuration...\n\n'

    for key in "${required_keys[@]}"; do

        if [[ ! -v "DEPLOYMENT_CONFIG[$key]" ]]; then
            printf 'ERROR: Required key is missing: %s\n' "$key" >&2
            validation_failed=true

        elif [[ -z "${DEPLOYMENT_CONFIG[$key]}" ]]; then
            printf 'ERROR: Required key is empty: %s\n' "$key" >&2
            validation_failed=true

        else
            printf 'OK: %s is configured.\n' "$key"
        fi

    done

    if [[ "$validation_failed" == "true" ]]; then
        return 1
    fi

    return 0
}

if validate_required_keys; then
    printf '\nSUCCESS: Configuration validation passed.\n'
else
    printf '\nERROR: Configuration validation failed. Deployment aborted.\n' >&2
    exit 1
fi
