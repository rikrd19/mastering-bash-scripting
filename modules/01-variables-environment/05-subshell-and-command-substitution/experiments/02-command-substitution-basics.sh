#!/usr/bin/env bash

DEPLOY_ENV="production"

CURRENT_DATE=$(date)

printf 'Environment: %s\n' "$DEPLOY_ENV"
printf 'Current date: %s\n' "$CURRENT_DATE"
