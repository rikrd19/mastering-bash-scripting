#!/usr/bin/env bash

validate_environment() {
    printf 'Validating environment...\n'
    return 1
}

main() {
    if validate_environment; then
        printf 'SUCCESS: Environment validation passed.\n'
    else
        printf 'ERROR: Environment validation failed.\n' >&2
        return 1 # Exits only main(), returning a non-zero status
    fi

    printf 'This message should not appear inside main.\n'
}

main
