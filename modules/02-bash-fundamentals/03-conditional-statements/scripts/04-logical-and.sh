#!/usr/bin/env bash

set -euo pipefail

ENVIRONMENT="production"
REPLICAS=1

MIN_REPLICAS=2

if [[ "$ENVIRONMENT" == "production" ]] &&
   [[ "$REPLICAS" -ge "$MIN_REPLICAS" ]]; then

    printf 'Deployment requirements satisfied.\n'

else
    printf 'ERROR: Deployment requirements not satisfied.\n' >&2
    exit 1
fi

printf 'Exit status: %s\n' "$?"