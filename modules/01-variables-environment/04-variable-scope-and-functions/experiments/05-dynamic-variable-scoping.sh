#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

deploy_application() {
    local DEPLOY_REGION="eu-west-1"

    configure_network
}

configure_network() {
    printf 'Network configuration region: %s\n' "$DEPLOY_REGION"
}

deploy_application

BASH