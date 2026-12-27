#!/usr/bin/env bash

set -euo pipefail

deploy_application() {
    if [[ "$#" -ne 2 ]]; then
        printf 'ERROR: Expected 2 arguments, received %s.\n' "$#" >&2
        return 1
    fi

    local application="$1"
    local environment="$2"

    printf 'Deploying %s to %s.\n' "$application" "$environment"
}

deploy_application "payment-api" "staging"
