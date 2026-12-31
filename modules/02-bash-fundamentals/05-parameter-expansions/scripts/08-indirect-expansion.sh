#!/usr/bin/env bash

set -euo pipefail

APPLICATION="payment-api"
ENVIRONMENT="production"
VERSION="2.5.0"

VARIABLE_NAME="APPLICATION"

printf 'Variable name: %s\n' "$VARIABLE_NAME"
printf 'Indirect value: %s\n' "${!VARIABLE_NAME}"

VARIABLE_NAME="ENVIRONMENT"

printf '\nVariable name: %s\n' "$VARIABLE_NAME"
printf 'Indirect value: %s\n' "${!VARIABLE_NAME}"

VARIABLE_NAME="VERSION"

printf '\nVariable name: %s\n' "$VARIABLE_NAME"
printf 'Indirect value: %s\n' "${!VARIABLE_NAME}"
