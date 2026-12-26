#!/usr/bin/env bash

set -euo pipefail

REGION="eu-west-1"

PRIMARY_REGION="eu-west-1"
SECONDARY_REGION="eu-central-1"

if [[ "$REGION" == "$PRIMARY_REGION" ]] ||
   [[ "$REGION" == "$SECONDARY_REGION" ]]; then

    printf 'Deployment region is authorized: %s\n' "$REGION"

else
    printf 'ERROR: Unauthorized deployment region.\n' >&2
    exit 1
fi
