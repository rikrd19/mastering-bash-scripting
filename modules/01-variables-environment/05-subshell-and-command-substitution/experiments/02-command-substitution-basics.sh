#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

DEPLOY_ENV="production"

CURRENT_DATE=$(date)

printf 'Environment: %s\n' "$DEPLOY_ENV"
printf 'Current date: %s\n' "$CURRENT_DATE"

BASH