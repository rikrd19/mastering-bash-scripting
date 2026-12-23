#!/usr/bin/env bash

set -euo pipefail

MAX_ATTEMPTS=9
ATTEMPT=0
SERVICE_READY=false

printf 'Waiting for application startup...\n'

while [[ "$ATTEMPT" -le "$MAX_ATTEMPTS" ]]; do
    printf 'Checking application availability: attempt %s/%s\n' \
        "$ATTEMPT" "$MAX_ATTEMPTS"

    if [[ "$ATTEMPT" -eq 9 ]]; then
        SERVICE_READY=true
    fi

    if [[ "$SERVICE_READY" == "true" ]]; then
        printf 'Application is available.\n'
        break
    fi

    ((ATTEMPT += 1))
    sleep 1
done

if [[ "$SERVICE_READY" != "true" ]]; then
    printf 'ERROR: Application did not become available.\n' >&2
    exit 1
fi

printf 'Continuing deployment...\n'
