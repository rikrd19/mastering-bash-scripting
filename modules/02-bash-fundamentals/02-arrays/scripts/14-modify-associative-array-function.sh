#!/usr/bin/env bash

set -euo pipefail

declare -A DEPLOYMENT_CONFIG

DEPLOYMENT_CONFIG[APPLICATION]="payment-api"
DEPLOYMENT_CONFIG[ENVIRONMENT]="staging" # Initial value: staging
DEPLOYMENT_CONFIG[VERSION]="2.5.1"       # Initial value: 2.5.1
DEPLOYMENT_CONFIG[REGION]="eu-west-1"

update_config() {
    local config_name="$1" # Target associative array name (passed by reference)
    local key="$2"         # Key to update
    local value="$3"       # New value to assign

    # Nameref pointing directly to the caller's associative array (Bash 4.3+).
    local -n config_ref="$config_name"

    config_ref["$key"]="$value"
}

printf 'Initial environment: %s\n' \
    "${DEPLOYMENT_CONFIG[ENVIRONMENT]}"

update_config DEPLOYMENT_CONFIG ENVIRONMENT production
update_config DEPLOYMENT_CONFIG VERSION 3.0.0

printf '\nUpdated deployment configuration:\n'

for key in "${!DEPLOYMENT_CONFIG[@]}"; do
    printf '%s: %s\n' "$key" "${DEPLOYMENT_CONFIG[$key]}"
done

printf '\nTotal entries: %s\n' "${#DEPLOYMENT_CONFIG[@]}"
