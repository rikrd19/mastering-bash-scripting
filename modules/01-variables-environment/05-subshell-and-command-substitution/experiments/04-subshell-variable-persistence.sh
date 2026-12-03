#!/usr/bin/env bash

DEPLOY_ENV="production"

RESULT=$(
    DEPLOY_ENV="staging"
    printf '%s\n' "$DEPLOY_ENV"
)

printf 'Captured value: %s\n' "$RESULT"
printf 'Parent value: %s\n' "$DEPLOY_ENV"

printf '\n===== SUBSHELL VARIABLE PERSISTENCE =====\n'  

DEPLOY_ENV="production"

RESULT=$(
    DEPLOY_ENV="staging"
    printf '%s\n' "$DEPLOY_ENV"
)

DEPLOY_ENV=$RESULT

printf 'Captured value: %s\n' "$RESULT"
printf 'Parent value: %s\n' "$DEPLOY_ENV"


