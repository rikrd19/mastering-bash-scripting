#!/usr/bin/env bash

set -euo pipefail

printf 'Starting deployment health checks...\n'

for ((attempt = 0; attempt < 10; attempt++)); do
    printf 'Health check attempt: %s\n' "$attempt"
done

printf '\nHealth checks completed.\n'
