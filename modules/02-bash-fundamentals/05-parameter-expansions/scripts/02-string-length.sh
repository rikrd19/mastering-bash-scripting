#!/usr/bin/env bash

set -euo pipefail

APPLICATION="payment-api"
ENVIRONMENT="production"
EMPTY_VALUE=""

printf '%s\n' "--- String Length ---"

printf 'Application: %s\n' "$APPLICATION"
printf 'Application length: %s\n' "${#APPLICATION}"

printf '\nEnvironment: %s\n' "$ENVIRONMENT"
printf 'Environment length: %s\n' "${#ENVIRONMENT}"

printf '\nEmpty value length: %s\n' "${#EMPTY_VALUE}"

printf '\n%s\n' "--- Positional Parameter Length ---"

if [[ "$#" -ge 1 ]]; then
    printf 'First argument: %s\n' "$1"
    printf 'First argument length: %s\n' "${#1}"
else
    printf 'First argument: \n'
    printf 'First argument length: 0\n'
fi

# Key concepts:
# 1. ${#VARIABLE} returns the character length of a string.
# 2. ${#1} returns the length of the first positional parameter when present.
# 3. $# checks how many arguments a script or function received.
# 4. Under set -u, validate positional parameter existence before dereferencing $1.