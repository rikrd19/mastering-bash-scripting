#!/usr/bin/env bash

set -euo pipefail

declare -A DEPLOYMENT_CONFIG

DEPLOYMENT_CONFIG[APPLICATION]="payment-api"
DEPLOYMENT_CONFIG[ENVIRONMENT]="production"
DEPLOYMENT_CONFIG[VERSION]="2.5.1"
DEPLOYMENT_CONFIG[REGION]="eu-west-1"

printf 'Deployment configuration:\n'
printf '%s\n' '-------------------------'

printf 'Application: %s\n' "${DEPLOYMENT_CONFIG[APPLICATION]}"
printf 'Environment: %s\n' "${DEPLOYMENT_CONFIG[ENVIRONMENT]}"
printf 'Version: %s\n' "${DEPLOYMENT_CONFIG[VERSION]}"
printf 'Region: %s\n' "${DEPLOYMENT_CONFIG[REGION]}"

printf '\nTotal configuration entries: %s\n' \
    "${#DEPLOYMENT_CONFIG[@]}"
