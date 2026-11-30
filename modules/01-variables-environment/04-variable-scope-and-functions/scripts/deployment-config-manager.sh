#!/usr/bin/env bash

# Deployment Configuration Manager
# Demonstrates Bash functions, variable scope and explicit parameter passing.

readonly SCRIPT_NAME="${0##*/}"

show_usage() {
    printf 'Usage: %s <application> <environment> <version>\n' "$SCRIPT_NAME"
    printf 'Example: %s payment-api production 2.5.1\n' "$SCRIPT_NAME"
}

validate_arguments() {
    if [[ "$#" -ne 3 ]]; then
        printf 'ERROR: Exactly three arguments are required.\n' >&2
        show_usage >&2
        return 1
    fi
}

show_deployment_configuration() {
    local application="$1"
    local environment="$2"
    local version="$3"

    printf '\n===== DEPLOYMENT CONFIGURATION =====\n'
    printf 'Application: %s\n' "$application"
    printf 'Environment: %s\n' "$environment"
    printf 'Version: %s\n' "$version"
}

prepare_deployment() {
    local application="$1"
    local environment="$2"
    local version="$3"

    show_deployment_configuration "$application" "$environment" "$version"

    printf '\nPreparing deployment for %s...\n' "$application"
    printf 'SUCCESS: Deployment configuration prepared.\n'
}

main() {
    if ! validate_arguments "$@"; then
        return 1
    fi

    local application="$1"
    local environment="$2"
    local version="$3"

    prepare_deployment "$application" "$environment" "$version"
}

main "$@"
