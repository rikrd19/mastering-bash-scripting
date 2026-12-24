#!/usr/bin/env bash

set -euo pipefail

declare -A DEPLOYMENT_CONFIG

DEPLOYMENT_CONFIG[APPLICATION]="payment-api"
DEPLOYMENT_CONFIG[ENVIRONMENT]="production"
DEPLOYMENT_CONFIG[VERSION]="2.5.1"
DEPLOYMENT_CONFIG[MAINTENANCE_WINDOW]=""

printf 'Checking deployment configuration...\n\n'

if [[ -v 'DEPLOYMENT_CONFIG[APPLICATION]' ]]; then
    printf 'APPLICATION: defined\n'
else
    printf 'APPLICATION: missing\n'
fi

if [[ -v 'DEPLOYMENT_CONFIG[ENVIRONMENT]' ]]; then
    printf 'ENVIRONMENT: defined\n'
else
    printf 'ENVIRONMENT: missing\n'
fi

if [[ -v 'DEPLOYMENT_CONFIG[VERSION]' ]]; then
    printf 'VERSION: defined\n'
else
    printf 'VERSION: missing\n'
fi

if [[ -v 'DEPLOYMENT_CONFIG[REGION]' ]]; then
    printf 'REGION: defined\n'
else
    printf 'REGION: missing\n'
fi

if [[ -v 'DEPLOYMENT_CONFIG[MAINTENANCE_WINDOW]' ]]; then
    printf 'MAINTENANCE_WINDOW: defined\n'
else
    printf 'MAINTENANCE_WINDOW: missing\n'
fi
