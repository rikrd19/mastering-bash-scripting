#!/usr/bin/env bash

set -euo pipefail

deploy_application() {
    local application="$1"
    local environment="$2"

    printf 'Application: %s\n' "$application"
    printf 'Environment: %s\n' "$environment"
}

deploy_application "payment-api" "staging"
