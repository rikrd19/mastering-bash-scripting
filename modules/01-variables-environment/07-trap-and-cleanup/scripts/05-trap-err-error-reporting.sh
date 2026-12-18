#!/usr/bin/env bash

set -euo pipefail

error_handler() {
    local exit_code="$1"
    local line_number="$2"
    local failed_command="$3"

    printf '\nERROR DETECTED\n' >&2
    printf 'Exit code: %s\n' "$exit_code" >&2
    printf 'Line number: %s\n' "$line_number" >&2
    printf 'Failed command: %s\n' "$failed_command" >&2
}

trap 'error_handler "$?" "$LINENO" "$BASH_COMMAND"' ERR

printf 'Deployment process started...\n'

printf 'Checking deployment configuration...\n'

printf 'Connecting to deployment server...\n'

false

printf 'Deployment completed successfully.\n'
