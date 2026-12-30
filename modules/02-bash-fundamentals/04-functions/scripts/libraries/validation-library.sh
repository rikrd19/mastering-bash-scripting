#!/usr/bin/env bash

if [[ -n "${VALIDATION_LIBRARY_LOADED:-}" ]]; then
    return 0
fi

VALIDATION_LIBRARY_LOADED=1

validation_check_environment() {
    local environment="${1-}"

    if [[ -z "$environment" ]]; then
        logging_error "Environment cannot be empty."
        return 1
    fi

    case "$environment" in
        development|staging|production)
            logging_info "Environment accepted: $environment"
            return 0
            ;;
        *)
            logging_error "Unsupported environment: $environment"
            return 1
            ;;
    esac
}

