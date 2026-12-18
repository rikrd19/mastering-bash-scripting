#!/usr/bin/env bash

set -euo pipefail

# Create a temporary file.
TEMP_FILE=$(mktemp)

# Define the cleanup function.
cleanup() {
    printf '\nCleaning up temporary resources...\n'

    if [[ -f "$TEMP_FILE" ]]; then
        rm -f "$TEMP_FILE"
        printf 'Temporary file removed.\n'
    fi
}

# Register the cleanup function.
trap cleanup EXIT

# Main deployment process.
printf 'Temporary file created: %s\n' "$TEMP_FILE"
printf 'Deployment simulation started...\n'

printf 'Temporary deployment data\n' > "$TEMP_FILE"

printf 'Deployment simulation completed.\n'
