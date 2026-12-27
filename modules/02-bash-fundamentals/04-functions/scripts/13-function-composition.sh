#!/usr/bin/env bash

set -euo pipefail

validate_deployment() {
    if [[ "$#" -ne 3 ]]; then
        printf 'ERROR: Expected 3 arguments, received %s.\n' "$#" >&2
        return 1
    fi

    return 0
}

prepare_deployment() {
    local application="$1"
    local environment="$2"
    local version="$3"

    printf 'Preparing deployment:\n'
    printf 'Application: %s\n' "$application"
    printf 'Environment: %s\n' "$environment"
    printf 'Version: %s\n' "$version"
}

deploy_application() {
    if ! validate_deployment "$@"; then
        return 1
    fi

    prepare_deployment "$@"

    printf 'Deployment workflow completed.\n'
}

deploy_application "payment-api" "staging" "2.5.1"
