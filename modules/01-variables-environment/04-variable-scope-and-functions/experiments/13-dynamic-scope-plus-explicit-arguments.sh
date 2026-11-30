#!/usr/bin/env bash

deploy_application() {
    local DEPLOY_REGION="eu-west-1"

    configure_network
}

configure_network() {
    printf 'Initial region: %s\n' "$DEPLOY_REGION"

    local DEPLOY_REGION="us-east-1"

    printf 'Updated region: %s\n' "$DEPLOY_REGION"
}

deploy_application