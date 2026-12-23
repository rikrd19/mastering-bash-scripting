#!/usr/bin/env bash

set -euo pipefail

APPLICATIONS=(
    "payment-api"
    "user-service"
    "notification-service"
)

printf '%s\n' "Initial applications:"
printf '%s\n' "${APPLICATIONS[@]}"

# Add an element to the end.
APPLICATIONS+=("inventory-service")

printf '\nAfter adding an application:\n'
printf '%s\n' "${APPLICATIONS[@]}"

# Modify an existing element.
APPLICATIONS[1]="authentication-service"

printf '\nAfter modifying the second application:\n'
printf '%s\n' "${APPLICATIONS[@]}"

# Remove an element by index.
unset 'APPLICATIONS[2]'

printf '\nAfter removing the third element:\n'
printf '%s\n' "${APPLICATIONS[@]}"

# Remove two or more elements by index.
unset 'APPLICATIONS[0]' 'APPLICATIONS[1]'

printf '\nAfter removing the first two elements:\n'
printf '%s\n' "${APPLICATIONS[@]}"

printf '\nTotal elements: %s\n' "${#APPLICATIONS[@]}"
