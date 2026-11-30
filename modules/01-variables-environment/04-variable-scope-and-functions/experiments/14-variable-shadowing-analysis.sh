#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

deploy_application() {
    local DEPLOY_REGION="eu-west-1"

    configure_network

    printf 'After configure_network: %s\n' "$DEPLOY_REGION"
}

configure_network() {
    printf 'Initial region: %s\n' "$DEPLOY_REGION"

    local DEPLOY_REGION="us-east-1"

    printf 'Updated region: %s\n' "$DEPLOY_REGION"
}

deploy_application

BASH