#!/usr/bin/env bash

set -euo pipefail

declare -A DEPLOYMENT_CONFIG

DEPLOYMENT_CONFIG[APPLICATION]="payment-api"
DEPLOYMENT_CONFIG[ENVIRONMENT]="production"
DEPLOYMENT_CONFIG[VERSION]="2.5.1"
DEPLOYMENT_CONFIG[REGION]="eu-west-1"

print_deployment_config() {
    local config_name="$1"
    local key

    # Create a nameref (Bash 4.3+) referencing the caller's associative array by name.
    local -n config_ref="$config_name"

    printf 'Deployment configuration:\n\n'

    for key in "${!config_ref[@]}"; do
        printf '%s: %s\n' "$key" "${config_ref[$key]}"
    done

    printf '\nTotal entries: %s\n' "${#config_ref[@]}"
}

print_deployment_config DEPLOYMENT_CONFIG
