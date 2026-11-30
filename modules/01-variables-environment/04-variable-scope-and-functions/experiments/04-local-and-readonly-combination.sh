#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

DEPLOY_ENV="production"

deploy_application() {
    local DEPLOY_REGION="eu-west-1"
    readonly DEPLOY_REGION

    printf 'Environment: %s\n' "$DEPLOY_ENV"
    printf 'Region: %s\n' "$DEPLOY_REGION"

    DEPLOY_REGION="us-east-1"

    printf 'Updated region: %s\n' "$DEPLOY_REGION"
}

deploy_application

BASH