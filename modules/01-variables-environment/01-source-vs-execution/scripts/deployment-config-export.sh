#!/usr/bin/env bash

export DEPLOY_ENV="production"
export DEPLOY_REGION="eu-west-1"

printf 'Configuration loaded: %s | %s\n' "$DEPLOY_ENV" "$DEPLOY_REGION"
