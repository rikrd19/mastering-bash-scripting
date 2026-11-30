#!/usr/bin/env bash

SCRIPT="modules/01-variables-environment/02-script-arguments/deploy.sh"

printf '\n===== TEST 1: VALID INPUT =====\n'
/opt/homebrew/bin/bash "$SCRIPT" production eu-west-1
printf 'Exit code: %s\n' "$?"

printf '\n===== TEST 2: MISSING ARGUMENTS =====\n'
/opt/homebrew/bin/bash "$SCRIPT"
printf 'Exit code: %s\n' "$?"

printf '\n===== TEST 3: INVALID ENVIRONMENT =====\n'
/opt/homebrew/bin/bash "$SCRIPT" testing eu-west-1
printf 'Exit code: %s\n' "$?"

printf '\n===== TEST 4: EXTRA ARGUMENT =====\n'
/opt/homebrew/bin/bash "$SCRIPT" production eu-west-1 backup
printf 'Exit code: %s\n' "$?"