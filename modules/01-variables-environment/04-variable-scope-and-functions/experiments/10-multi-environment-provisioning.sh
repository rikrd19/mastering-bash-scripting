#!/usr/bin/env bash

# Multi-Environment Provisioning
# Demonstrates reusability of functions across multiple infrastructure targets.

configure_network() {
    local -r region=""
    local -r environment=""

    printf '
===== NETWORK CONFIGURATION =====
'
    printf 'Region: %s
' ""
    printf 'Environment: %s
' ""
}

deploy_application() {
    local -r deploy_region="eu-west-1"
    local -r deploy_environment="production"

    configure_network "" ""
    configure_network "us-east-1" "staging"
}

deploy_application
