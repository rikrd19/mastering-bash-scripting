#!/usr/bin/env bash
set -euo pipefail

APPLICATIONS=(
    "payment-api"
    "user-service"
    "notification-service"
)

printf 'Processing %d applications...\n' "${#APPLICATIONS[@]}"

for i in $(seq 0 $((${#APPLICATIONS[@]} - 1))); do
    printf 'Application %d: %s\n' "$i" "${APPLICATIONS[$i]}"
done