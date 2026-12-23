#!/usr/bin/env bash

set -euo pipefail

attempt=0 # 1. Initialize counter

printf 'Starting service health checks...\n'

while [[ "$attempt" -le 9 ]]; do                   # 2. Condition: continue while attempt <= 9
    printf 'Health check attempt: %s\n' "$attempt" # 3. Print current attempt
    ((attempt += 1))                               # 4. Increment counter
done

printf '\nHealth checks completed.\n' # 5. Runs once the loop finishes
