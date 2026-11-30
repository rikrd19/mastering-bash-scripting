#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

deploy_application() {
    local DEPLOY_REGION="eu-west-1"

    configure_network "$DEPLOY_REGION"
}

configure_network() {
    local region="$1"

    printf 'Network configuration region: %s\n' "$region"
}

deploy_application

BASH