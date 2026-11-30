#!/usr/bin/env bash

deploy_application() {
    local DEPLOY_REGION="eu-west-1"

    configure_network "$DEPLOY_REGION" "production"
}

configure_network() {
    local region="$1"
    local environment="$2"

    printf 'Region: %s\n' "$region"
    printf 'Environment: %s\n' "$environment"
}

deploy_application