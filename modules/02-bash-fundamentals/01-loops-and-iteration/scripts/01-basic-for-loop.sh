#!/usr/bin/env bash

set -euo pipefail

APPLICATIONS=(
    "payment-api"
    "user-service"
    "notification-service"
)

printf 'Starting application inspection...\n'

for application in "${APPLICATIONS[@]}"; do
    printf 'Inspecting application: %s\n' "$application"
done

printf '\nApplication inspection completed.\n'
