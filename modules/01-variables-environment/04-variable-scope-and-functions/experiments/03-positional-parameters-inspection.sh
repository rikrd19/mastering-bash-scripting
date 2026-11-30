#!/usr/bin/env bash

# Functions Arguments
# Functions can take arguments, which are values passed to the function when it is called.


deployment_info() {
    local application="$1"
    local environment="$2"
    local version="$3"

    printf '\n===== DEPLOYMENT INFORMATION =====\n'
    printf 'Application: %s\n' "$application"
    printf 'Environment: %s\n' "$environment"
    printf 'version: %s\n' "$version"
    printf 'Total arguments received: %s\n' "$#"
    printf 'All arguments received: %s\n' 
    printf ' - %s\n' "$@"

    printf 'Running security validation for %s...\n' "$application"

}

deployment_info "payment-api" "production" "2.5.1"