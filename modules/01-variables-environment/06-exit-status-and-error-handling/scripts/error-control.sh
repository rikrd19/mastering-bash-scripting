#!/usr/bin/env bash

validate_environment(){
    printf 'Validating environment...\n'
    return 1
}

if validate_environment; then
    printf 'SUCCESS: Environment validation passed.\n'
else
    printf 'ERROR: Environment validation failed.\n' >&2
    exit 1 # Terminates the entire script
fi

printf 'This message should not appear.\n' # Not executed