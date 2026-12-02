#!/usr/bin/env bash

DEPLOY_ENV="production"

RESULT=$(
    printf '%s\n' "staging deployment in eu-west-1"
)

DEPLOY_ENV="$RESULT"

printf 'Updated deployment configuration: %s\n' "$DEPLOY_ENV"
