#!/usr/bin/env bash

set -euo pipefail

TEMP_FILE=$(mktemp)

cleanup() {
    printf '\nCLEANUP: Releasing temporary resources...\n'

    if [[ -f "$TEMP_FILE" ]]; then
        rm -f "$TEMP_FILE"
        printf 'CLEANUP: Temporary file removed.\n'
    fi
}

error_handler() {
    local exit_code="$1"
    local line_number="$2"
    local failed_command="$3"

    printf '\nERROR DETECTED\n' >&2
    printf 'Exit code: %s\n' "$exit_code" >&2
    printf 'Line number: %s\n' "$line_number" >&2
    printf 'Failed command: %s\n' "$failed_command" >&2
}

trap cleanup EXIT
trap 'error_handler "$?" "$LINENO" "$BASH_COMMAND"' ERR

printf 'Deployment process started...\n'

printf 'Creating temporary deployment data...\n'
printf 'Deployment configuration\n' > "$TEMP_FILE"

printf 'Validating deployment configuration...\n'

false

printf 'Deployment completed successfully.\n'
