#!/usr/bin/env bash

deploy_application() {
    local DEPLOY_REGION="eu-west-1"

    configure_network "$DEPLOY_REGION" "production"

    printf 'Original region: %s\n' "$DEPLOY_REGION"
}

configure_network() {
    local region="$1"
    local environment="$2"

    region="us-east-1"
    environment="staging"
}

deploy_application