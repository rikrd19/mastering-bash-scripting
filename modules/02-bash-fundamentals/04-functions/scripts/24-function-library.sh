#!/usr/bin/env bash

print_info() {
    printf '[INFO] %s\n' "$1"
}

print_error() {
    printf '[ERROR] %s\n' "$1" >&2
}

validate_environment() {
    local environment="${1-}"

    if [[ -z "$environment" ]]; then
        print_error "Environment cannot be empty."
        return 1
    fi

    case "$environment" in
        development|staging|production)
            print_info "Environment accepted: $environment"
            return 0
            ;;
        *)
            print_error "Unsupported environment: $environment"
            return 1
            ;;
    esac
}

