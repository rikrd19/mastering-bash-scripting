#!/usr/bin/env bash

set -euo pipefail

readonly SCRIPT_NAME="${0##*/}"

show_usage() {
    printf 'Usage: %s <environment>\n' "$SCRIPT_NAME"
    printf 'Environments: development (dev), staging (stage, stg), production (prod)\n'
}

validate_arguments() {
    if [[ "$#" -ne 1 ]]; then
        printf 'ERROR: Exactly one argument is required.\n' >&2
        show_usage >&2
        return 1
    fi
}

main() {
    if ! validate_arguments "$@"; then
        return 2
    fi

    local environment="$1"

    case "$environment" in
        development|dev)
            printf 'Environment: development\n'
            printf 'Deployment profile: development\n'
            printf 'Debug mode: enabled\n'
            ;;

        staging|stage|stg)
            printf 'Environment: staging\n'
            printf 'Deployment profile: staging\n'
            printf 'Debug mode: enabled\n'
            ;;

        production|prod)
            printf 'Environment: production\n'
            printf 'Deployment profile: production\n'
            printf 'Debug mode: disabled\n'
            ;;

        *)
            printf 'ERROR: Unsupported environment: %s\n' "$environment" >&2
            show_usage >&2
            return 1
            ;;
    esac

    printf '\nEnvironment validation completed.\n'
}

main "$@"
