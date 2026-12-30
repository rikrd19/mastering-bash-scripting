#!/usr/bin/env bash

set -euo pipefail

APPLICATION="payment-api"
ENVIRONMENT="production"
VERSION="2.5.1"

printf '%s\n' "--- Substring Extraction ---"

printf 'Application: %s\n' "$APPLICATION"
printf 'First 7 characters: %s\n' "${APPLICATION:0:7}"
# Space before -3 is required so Bash treats it as a negative offset rather than the :- default operator.
printf 'Last 3 characters: %s\n' "${APPLICATION: -3}"

printf '\nEnvironment: %s\n' "$ENVIRONMENT"
printf 'First 4 characters: %s\n' "${ENVIRONMENT:0:4}"

printf '\nVersion: %s\n' "$VERSION"
printf 'Major version: %s\n' "${VERSION:0:1}"

