#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

DEPLOY_ENV="production"

RESULT=$(
    DEPLOY_ENV="staging"
    printf '%s\n' "$DEPLOY_ENV"
)

printf 'Captured value: %s\n' "$RESULT"
printf 'Parent value: %s\n' "$DEPLOY_ENV"

BASH

printf '\n===== SUBSHELL VARIABLE PERSISTENCE =====\n'

/opt/homebrew/bin/bash <<'BASH'

DEPLOY_ENV="production"

RESULT=$(
    DEPLOY_ENV="staging"
    printf '%s\n' "$DEPLOY_ENV"
)

DEPLOY_ENV=$RESULT

printf 'Captured value: %s\n' "$RESULT"
printf 'Parent value: %s\n' "$DEPLOY_ENV"

BASH

