#!/usr/bin/env bash

validate_environment() {
    printf 'Validating environment...\n'
    return 1
}

# Handle function failure explicitly and terminate the script
if ! validate_environment; then
    printf 'ERROR: Environment validation failed. Aborting.\n' >&2
    exit 1 # Stops the entire script immediately
fi

printf 'Script continues execution...\n' # Not executed
