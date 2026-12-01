#!/usr/bin/env bash

set -euo pipefail

readonly SCRIPT_NAME="${0##*/}"
readonly DEFAULT_ENVIRONMENT="development"

show_usage() {
    printf 'Usage: %s <application-name> <environment>\n' "$SCRIPT_NAME"
    printf 'Example: %s payment-api production\n' "$SCRIPT_NAME"
}

validate_arguments() {
    if [[ "$#" -ne 2 ]]; then
        printf 'ERROR: Exactly two arguments are required.\n' >&2
        show_usage >&2
        return 1
    fi

    local application="$1"
    local environment="$2"

    if [[ ! "$application" =~ ^[a-zA-Z0-9-]+$ ]]; then
        printf 'ERROR: Invalid application name: %s\n' "$application" >&2
        return 1
    fi

    case "$environment" in
    development | staging | production)
        return 0
        ;;
    *)

        printf 'ERROR: Unsupported environment: %s\n' "$environment" >&2
        return 1
        ;;
    esac
}

show_configuration() {
    local application="$1"
    local environment="$2"

    printf '\n===== DEPLOYMENT CONFIGURATION =====\n'
    printf 'Application: %s\n' "$application"
    printf 'Environment: %s\n' "$environment"
    printf 'Default environment: %s\n' "$DEFAULT_ENVIRONMENT"
}

prepare_deployment() {
    local application="$1"
    local environment="$2"

    printf '\nPreparing deployment...\n'
    show_configuration "$application" "$environment"
    printf '\nSUCCESS: Deployment configuration prepared.\n'
}

main() {
    if ! validate_arguments "$@"; then
        return 1
    fi

    local application="$1"
    local environment="$2"

    prepare_deployment "$application" "$environment"
}

main "$@"
