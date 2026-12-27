#!/usr/bin/env bash

set -euo pipefail

show_environment() {
    local ENVIRONMENT="testing"

    printf 'Environment from show_environment: %s\n' "$ENVIRONMENT"
}

deploy_application() {
    local ENVIRONMENT="staging"

    printf 'Environment from deploy_application: %s\n' "$ENVIRONMENT"

    show_environment

    printf 'Environment after show_environment: %s\n' "$ENVIRONMENT"
}

ENVIRONMENT="development"

printf 'Global environment: %s\n' "$ENVIRONMENT"

deploy_application

printf 'Final global environment: %s\n' "$ENVIRONMENT"
