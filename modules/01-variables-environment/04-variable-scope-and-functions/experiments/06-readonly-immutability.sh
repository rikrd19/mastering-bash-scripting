#!/usr/bin/env bash

# Read-Only Variables and Variable Shadowing

configure_deployment() {
    local -r environment="production"  # Read-only variable

    printf 'Environment: %s\n' "$environment"

    environment="development"  # Attempting to modify a read-only variable

    printf 'New Environment: %s\n' "$environment"
}

configure_deployment