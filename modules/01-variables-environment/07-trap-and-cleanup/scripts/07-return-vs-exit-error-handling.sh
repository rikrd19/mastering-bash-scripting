#!/usr/bin/env bash

set -euo pipefail

validate_configuration() {
    printf 'Validating deployment configuration...\n'

    printf 'ERROR: Invalid configuration detected.\n' >&2

    return 1
}

printf 'Starting deployment...\n'

if validate_configuration; then
    printf 'Configuration is valid.\n'
else
    printf 'Deployment cancelled by validation failure.\n'
fi

printf 'Script execution continues.\n'
