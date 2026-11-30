#!/usr/bin/env bash

# Function Parameters and Explicit Dependencies
# Demonstrates passing configuration arguments explicitly to configure network settings.

configure_network() {
    local -r region=""
    local -r environment=""

    printf '%s
' "===== NETWORK CONFIGURATION ====="
    printf 'Region: %s
' ""
    printf 'Environment: %s
' ""
}

deploy_application() {
    local -r deploy_region="eu-west-1"
    local -r deploy_environment="production"

    configure_network "" ""
}

deploy_application
