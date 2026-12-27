#!/usr/bin/env bash

set -euo pipefail

ENVIRONMENT="testing"

case "$ENVIRONMENT" in
    development|dev)
        printf 'Development environment selected.\n'
        ;;

    staging|stage|stg)
        printf 'Staging environment selected.\n'
        ;;

    production|prod)
        printf 'Production environment selected.\n'
        ;;

    *)
        printf 'ERROR: Unsupported environment: %s\n' "$ENVIRONMENT" >&2
        exit 1
        ;;
esac
