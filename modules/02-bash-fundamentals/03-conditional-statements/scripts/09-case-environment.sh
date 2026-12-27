#!/usr/bin/env bash

set -euo pipefail

ENVIRONMENT="production"

case "$ENVIRONMENT" in
    development)
        printf 'Development deployment selected.\n'
        ;;

    staging)
        printf 'Staging deployment selected.\n'
        ;;

    production)
        printf 'Production deployment selected.\n'
        ;;

    *)
        printf 'ERROR: Unsupported deployment environment.\n' >&2
        exit 1
        ;;
esac

printf 'Environment selection completed.\n'
