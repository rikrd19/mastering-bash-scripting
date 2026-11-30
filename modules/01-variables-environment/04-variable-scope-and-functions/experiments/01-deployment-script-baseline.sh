#!/usr/bin/env bash

DEPLOY_ENV="production"

deploy_to_staging() {
    DEPLOY_ENV="staging"
}

deploy_to_staging

printf 'Deployment environment: %s\n' "$DEPLOY_ENV"