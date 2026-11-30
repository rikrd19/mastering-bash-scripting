#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

DEPLOY_ENV="production"

deploy_to_staging() {
    local DEPLOY_ENV="staging"

    printf 'Inside function: %s\n' "$DEPLOY_ENV"
}

printf 'Before function: %s\n' "$DEPLOY_ENV"

deploy_to_staging

printf 'After function: %s\n' "$DEPLOY_ENV"

BASH