#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

deploy_application() {
    local DEPLOY_REGION="eu-west-1"

    configure_network
}

configure_network() {
    printf 'Inside configure_network: %s\n' "$DEPLOY_REGION"
}

deploy_application

printf 'Outside deploy_application: %s\n' "${DEPLOY_REGION:-NOT DEFINED}"

BASH