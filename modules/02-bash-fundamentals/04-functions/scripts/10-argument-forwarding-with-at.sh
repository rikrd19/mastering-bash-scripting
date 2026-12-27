#!/usr/bin/env bash

set -euo pipefail

process_arguments() {
    printf 'Received arguments:\n'

    for argument in "$@"; do
        printf '  <%s>\n' "$argument"
    done
}

deploy_application() {
    printf 'Forwarding deployment arguments...\n'

    process_arguments "$@"
}

deploy_application "payment-api" "staging environment" "2.5.1"
