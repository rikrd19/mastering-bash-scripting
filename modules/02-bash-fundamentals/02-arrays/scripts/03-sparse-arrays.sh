#!/usr/bin/env bash

set -euo pipefail

APPLICATIONS=(
    "payment-api"
    "user-service"
    "notification-service"
    "inventory-service"
)

printf 'Initial array:\n'

for index in "${!APPLICATIONS[@]}"; do
    printf 'Index: %s | Application: %s\n' \
        "$index" "${APPLICATIONS[$index]}"
done

# Remove the element at index 1.
unset 'APPLICATIONS[1]'

printf '\nArray after removing index 1:\n'

for index in "${!APPLICATIONS[@]}"; do
    printf 'Index: %s | Application: %s\n' \
        "$index" "${APPLICATIONS[$index]}"
done

printf '\nTotal elements: %s\n' "${#APPLICATIONS[@]}"
printf 'Existing indexes: %s\n' "${!APPLICATIONS[@]}"

# View all elements in one line
printf '\nExisting indexes: %s\n' "${!APPLICATIONS[*]}"
