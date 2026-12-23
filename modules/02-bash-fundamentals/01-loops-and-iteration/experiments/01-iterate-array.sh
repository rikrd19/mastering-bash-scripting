#!/usr/bin/env bash
set -euo pipefail

APPLICATIONS=(
    "payment-api"
    "user-service"
    "notification-service"
)

printf 'Processing %d arguments...\n' "${#APPLICATIONS[@]}"

for app in "${APPLICATIONS[@]}"; do
    printf 'Application processed: %s\n' "$app"
done