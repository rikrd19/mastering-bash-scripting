#!/usr/bin/env bash

set -euo pipefail

show_arguments() {
    printf 'Using "$@":\n'

    for argument in "$@"; do
        printf '  <%s>\n' "$argument"
    done

    printf '\nUsing "$*":\n'

    for argument in "$*"; do
        printf '  <%s>\n' "$argument"
    done
}

show_arguments "payment-api" "staging environment" "2.5.1"
