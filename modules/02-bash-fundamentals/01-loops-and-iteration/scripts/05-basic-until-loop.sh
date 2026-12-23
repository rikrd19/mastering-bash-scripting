#!/usr/bin/env bash

set -euo pipefail

ATTEMPT=0
MAX_ATTEMPTS=9

printf 'Starting service availability checks...\n'

until [[ "$ATTEMPT" -gt "$MAX_ATTEMPTS" ]]; do
    printf 'Checking service: attempt %s/%s\n' \
        "$ATTEMPT" "$MAX_ATTEMPTS"

    ((ATTEMPT += 1))
    sleep 1
done

printf '\nMaximum number of checks reached.\n'
