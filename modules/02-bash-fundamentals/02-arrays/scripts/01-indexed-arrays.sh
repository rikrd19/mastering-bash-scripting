#!/usr/bin/env bash

set -euo pipefail

APPLICATIONS=(
    "payment-api"
    "user-service"
    "notification-service"
)

printf '%s\n' "Application inventory:"
printf '%s\n' "----------------------"

# for application in "${APPLICATIONS[@]}"; do
#     printf '%s\n' "$application"
# done

printf 'First application: %s\n' "${APPLICATIONS[0]}"
printf 'Second application: %s\n' "${APPLICATIONS[1]}"
printf 'Third application: %s\n' "${APPLICATIONS[2]}"

printf '\nTotal applications: %s\n' "${#APPLICATIONS[@]}"