#!/usr/bin/env bash

set -u

usage() {
    printf 'Usage: %s <environment> <region>\n' "$0"
    printf 'Allowed environments: development, staging, production\n'
}

if [[ "$#" -ne 2 ]]; then
    printf 'ERROR: Expected exactly 2 arguments. Received: %s\n' "$#" >&2
    usage
    exit 1
fi

DEPLOY_ENV="$1"
DEPLOY_REGION="$2"

case "$DEPLOY_ENV" in
    development|staging|production)
        ;;
    *)
        printf 'ERROR: Invalid environment: %s\n' "$DEPLOY_ENV" >&2
        usage
        exit 1
        ;;
esac

printf '%s\n' "===== DEPLOYMENT CONFIGURATION ====="
printf 'Environment: %s\n' "$DEPLOY_ENV"
printf 'Region: %s\n' "$DEPLOY_REGION"

exit 0