#!/usr/bin/env bash

set -euo pipefail

TEMP_FILE=$(mktemp)

cleanup() {
    printf '\nCleaning up temporary resources...\n'

    if [[ -f "$TEMP_FILE" ]]; then
        rm -f "$TEMP_FILE"
        printf 'Temporary file removed.\n'
    fi
}

handle_interrupt() {
    printf '\nWARNING: Operation interrupted by user (SIGINT).\n'
    exit 130
}

handle_termination() {
    printf '\nWARNING: Termination requested (SIGTERM).\n'
    exit 143
}

trap cleanup EXIT
trap handle_interrupt INT
trap handle_termination TERM

printf 'Maintenance process started...\n'
printf 'Temporary maintenance data\n' > "$TEMP_FILE"

while true; do
    printf 'Maintenance operation in progress...\n'
    sleep 2
done
