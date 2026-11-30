#!/usr/bin/env bash

SCRIPT="./modules/01-variables-environment/02-script-arguments/deploy.sh"

printf '\n===== TEST 3: INVALID ENVIRONMENT =====\n'
"$SCRIPT" testing eu-west-1
printf 'Exit code: %s\n' "$?"

printf '\n===== TEST 4: EXTRA ARGUMENT =====\n'
"$SCRIPT" production eu-west-1 backup
printf 'Exit code: %s\n' "$?"