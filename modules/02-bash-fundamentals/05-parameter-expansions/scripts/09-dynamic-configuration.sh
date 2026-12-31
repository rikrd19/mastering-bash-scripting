#!/usr/bin/env bash

set -euo pipefail

DEVELOPMENT_URL="https://dev.example.com"
STAGING_URL="https://staging.example.com"
PRODUCTION_URL="https://api.example.com"

ENVIRONMENT="staging"

VARIABLE_NAME="${ENVIRONMENT^^}_URL"

printf 'Selected environment: %s\n' "$ENVIRONMENT"
printf 'Configuration variable: %s\n' "$VARIABLE_NAME"
printf 'Deployment URL: %s\n' "${!VARIABLE_NAME}"
