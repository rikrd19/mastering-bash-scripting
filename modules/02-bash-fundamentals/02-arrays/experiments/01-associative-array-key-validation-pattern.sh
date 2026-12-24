#!/usr/bin/env bash

set -euo pipefail

# ------------------------------------------------------------------
# Deployment configuration
# ------------------------------------------------------------------
declare -A DEPLOYMENT_CONFIG

DEPLOYMENT_CONFIG[APPLICATION]="payment-api"
DEPLOYMENT_CONFIG[ENVIRONMENT]="production"
DEPLOYMENT_CONFIG[VERSION]="2.5.1"
DEPLOYMENT_CONFIG[MAINTENANCE_WINDOW]=""
# DEPLOYMENT_CONFIG[REGION] is intentionally omitted to test missing-key detection

# ------------------------------------------------------------------
# Required configuration keys
# ------------------------------------------------------------------
REQUIRED_KEYS=(
    "APPLICATION"
    "ENVIRONMENT"
    "VERSION"
    "REGION"
    "MAINTENANCE_WINDOW"
)

printf 'Checking deployment configuration...\n\n'

missing=0

for key in "${REQUIRED_KEYS[@]}"; do
    if [[ -v "DEPLOYMENT_CONFIG[$key]" ]]; then
        if [[ -n "${DEPLOYMENT_CONFIG[$key]}" ]]; then
            printf '%s: defined (%s)\n' "$key" "${DEPLOYMENT_CONFIG[$key]}"
        else
            printf '%s: defined but empty\n' "$key"
        fi
    else
        printf '%s: missing\n' "$key"
        missing=1
    fi
done

# Exit with a non-zero status if any required keys are missing.
if (( missing )); then
    printf '\nERROR: Deployment configuration is incomplete.\n' >&2
    exit 1
fi

printf '\nConfiguration is valid.\n'