#!/usr/bin/env bash

set -euo pipefail

APPLICATION="Payment-API"
ENVIRONMENT="PRODUCTION"

printf 'Original application: %s\n' "$APPLICATION"
printf 'First character uppercase: %s\n' "${APPLICATION^}"
printf 'All uppercase: %s\n' "${APPLICATION^^}"

printf '\nOriginal environment: %s\n' "$ENVIRONMENT"
printf 'First character lowercase: %s\n' "${ENVIRONMENT,}"
printf 'All lowercase: %s\n' "${ENVIRONMENT,,}"
