#!/usr/bin/env bash

deploy_application() {
    local DEPLOY_REGION="eu-west-1"
}

configure_network() {
    printf 'Network configuration region: %s\n' "$DEPLOY_REGION"
}

deploy_application
configure_network