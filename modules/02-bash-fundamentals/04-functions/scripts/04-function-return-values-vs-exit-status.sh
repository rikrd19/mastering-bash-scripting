#!/usr/bin/env bash

set -euo pipefail

validate_environment() {
    local environment="$1"

    if [[ "$environment" == "production" ]]; then
        return 0
    fi

    return 1
}

get_deployment_target() {
    local environment="$1"

    printf '/opt/app/%s\n' "$environment"
}

ENVIRONMENT="production"

if validate_environment "$ENVIRONMENT"; then
    printf 'Environment validation: SUCCESS\n'
else
    printf 'Environment validation: FAILED\n'
    exit 1
fi

DEPLOYMENT_TARGET=$(get_deployment_target "$ENVIRONMENT")

printf 'Deployment target: %s\n' "$DEPLOYMENT_TARGET"
