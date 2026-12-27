#!/usr/bin/env bash

set -euo pipefail

ENVIRONMENT="development"

show_environment() {
    local ENVIRONMENT="production"

    printf 'Inside function: %s\n' "$ENVIRONMENT"
}

printf 'Before function: %s\n' "$ENVIRONMENT"

show_environment

printf 'After function: %s\n' "$ENVIRONMENT"
