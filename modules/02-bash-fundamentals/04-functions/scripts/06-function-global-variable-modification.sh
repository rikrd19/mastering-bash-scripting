#!/usr/bin/env bash

set -euo pipefail

ENVIRONMENT="development"

set_environment() {
    ENVIRONMENT="production"

    printf 'Inside function: %s\n' "$ENVIRONMENT"
}

printf 'Before function: %s\n' "$ENVIRONMENT"

set_environment

printf 'After function: %s\n' "$ENVIRONMENT"
