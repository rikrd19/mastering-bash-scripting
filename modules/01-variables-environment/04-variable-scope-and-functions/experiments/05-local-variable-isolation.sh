#!/usr/bin/env bash

# Local Variables not Modifying Global Variables

application="payment-api"

deploy_application() {
    local application="customer-api"

    printf 'Inside: %s\n' "$application"
    application="billing-api"
    printf 'Inside after modification: %s\n' "$application"
}

deploy_application

printf 'Outside: %s\n' "$application"