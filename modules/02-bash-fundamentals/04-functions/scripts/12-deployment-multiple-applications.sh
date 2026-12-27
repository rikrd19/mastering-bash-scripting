#!/usr/bin/env bash

set -euo pipefail

deploy_applications() {
    if [[ "$#" -eq 0 ]]; then
        printf 'ERROR: At least one application is required.\n' >&2
        return 1
    fi

    printf 'Applications scheduled for deployment: %s\n' "$#"

    for application in "$@"; do
        printf 'Deploying application: %s\n' "$application"
    done

    printf 'All deployment requests processed.\n'
}

deploy_applications \
    "payment-api" \
    "user-service" \
    "notification service"
