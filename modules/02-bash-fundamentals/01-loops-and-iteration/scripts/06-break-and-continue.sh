#!/usr/bin/env bash

set -euo pipefail

printf 'Starting deployment checks...\n'

for attempt in {1..7}; do

    if [[ "$attempt" -eq 3 ]]; then
        printf 'Skipping attempt 3.\n'
        continue
    fi

    if [[ "$attempt" -eq 6 ]]; then
        printf 'Stopping checks at attempt 6.\n'
        break
    fi

    printf 'Executing deployment check: %s\n' "$attempt"

done

printf '\nDeployment checks completed.\n'
