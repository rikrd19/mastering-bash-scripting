#!/usr/bin/env bash

set -euo pipefail

get_deployment_target() {
    local application="$1"
    local environment="$2"

    printf '/opt/%s/%s\n' "$environment" "$application"
}

APPLICATION="payment-api"
ENVIRONMENT="staging"

DEPLOYMENT_TARGET=$(get_deployment_target "$APPLICATION" "$ENVIRONMENT")

printf 'Application: %s\n' "$APPLICATION"
printf 'Environment: %s\n' "$ENVIRONMENT"
printf 'Deployment target: %s\n' "$DEPLOYMENT_TARGET"
