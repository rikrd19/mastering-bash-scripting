#!/usr/bin/env bash

set -euo pipefail

ENVIRONMENT="staging"
# ENVIRONMENT="process"     # Uncomment to test the fallback error branch

if [[ "$ENVIRONMENT" == "development" ]]; then
    printf 'Development environment detected.\n'

elif [[ "$ENVIRONMENT" == "staging" ]]; then
    printf 'Staging environment detected.\n'

elif [[ "$ENVIRONMENT" == "production" ]]; then
    printf 'Production environment detected.\n'

else
    printf 'ERROR: Unknown deployment environment.\n' >&2
    exit 1
fi

printf 'Environment validation completed.\n'

printf 'Exit status: %s\n' "$?"