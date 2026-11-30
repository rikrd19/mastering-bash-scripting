#!/usr/bin/env bash

printf '%s\n' "===== DEPLOYMENT CONFIGURATION ====="

printf 'Script: %s\n' "$0"
printf 'Environment: %s\n' "$1"
printf 'Region: %s\n' "$2"
printf 'Number of arguments: %s\n' "$#"

printf '%s\n' "===== RECEIVED ARGUMENTS ====="

for argument in "$@"; do
    printf 'Argument: %s\n' "$argument"
done