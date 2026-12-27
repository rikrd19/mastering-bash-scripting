#!/usr/bin/env bash

set -euo pipefail

deploy_application() {
    if [[ "$#" -ne 3 ]]; then
        printf 'ERROR: Expected 3 arguments, received %s.\n' "$#" >&2
        return 1
    fi

    local application="$1"
    local environment="$2"
    local version="$3"

    printf 'Deployment started.\n'
    printf 'Application: %s\n' "$application"
    printf 'Environment: %s\n' "$environment"
    printf 'Version: %s\n' "$version"
    printf 'Deployment completed.\n'
}

deploy_application "payment-api" "staging" "2.5.1"
