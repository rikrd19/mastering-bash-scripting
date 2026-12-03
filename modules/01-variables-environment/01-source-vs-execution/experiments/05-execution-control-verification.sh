#!/usr/bin/env bash

LAB_FILE="modules/01-variables-environment/01-source-vs-execution/deployment-config-export.sh"

printf '\n===== CHECK FILE =====\n'
ls -l "$LAB_FILE"

printf '\n===== RESET VARIABLES =====\n'
unset DEPLOY_ENV DEPLOY_REGION

printf '\n===== LOAD CONFIGURATION =====\n'
source "$LAB_FILE"

printf '\n===== CHECK PARENT SHELL =====\n'
printf 'Parent: %s | %s\n' "$DEPLOY_ENV" "$DEPLOY_REGION"

printf '\n===== CHECK CHILD PROCESS =====\n'
/opt/homebrew/bin/bash -c '
    printf "Child: %s | %s\n" "$DEPLOY_ENV" "$DEPLOY_REGION"
'