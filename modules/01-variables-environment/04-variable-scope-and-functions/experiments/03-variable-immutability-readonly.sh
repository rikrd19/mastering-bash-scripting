#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

readonly DEPLOY_ENV="production"

printf 'Initial environment: %s\n' "$DEPLOY_ENV"

DEPLOY_ENV="staging"

printf 'Final environment: %s\n' "$DEPLOY_ENV"

BASH