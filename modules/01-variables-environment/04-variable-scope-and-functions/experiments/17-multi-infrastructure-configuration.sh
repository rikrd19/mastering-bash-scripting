#!/usr/bin/env bash

configure_network() {
    local -r region="$1"
    local -r environment="$2"

    printf '\n===== NETWORK CONFIGURATION =====\n'
    printf 'Region: %s\n' "$region"
    printf 'Environment: %s\n' "$environment"
}

deploy_application() {
    local -r deploy_region="eu-west-1"
    local -r deploy_environment="production"

    configure_network "$deploy_region" "$deploy_environment"

    configure_network "us-east-1" "staging"
}

deploy_application