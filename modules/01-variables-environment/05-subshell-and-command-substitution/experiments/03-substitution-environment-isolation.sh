#!/usr/bin/env bash

DEPLOY_ENV="production"

RESULT=$(DEPLOY_ENV="staging"; printf '%s\n' "$DEPLOY_ENV")

printf 'Captured result: %s\n' "$RESULT"
printf 'Parent environment: %s\n' "$DEPLOY_ENV"

