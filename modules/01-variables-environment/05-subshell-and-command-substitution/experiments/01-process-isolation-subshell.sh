#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

DEPLOY_ENV="production"

printf 'Before subshell: %s\n' "$DEPLOY_ENV"

(
    DEPLOY_ENV="staging"
    printf 'Inside subshell: %s\n' "$DEPLOY_ENV"
)

printf 'After subshell: %s\n' "$DEPLOY_ENV"

BASH
