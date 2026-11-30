#!/usr/bin/env bash

# Functions Arguments
# Functions can take arguments, which are values passed to the function when it is called.

security_check() {
    local environment="$1"
    printf '\n'
    printf '%s\n' \
        'SECURITY CHECK' \
        "Environment: $environment" \
        'Running security validation...' \
        'Security validation completed.'
}

security_check "production"
