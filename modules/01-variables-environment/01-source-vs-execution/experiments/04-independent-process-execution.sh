#!/usr/bin/env bash

printf '\n===== EXECUTE AS INDEPENDENT PROCESS =====\n'

unset DEPLOY_ENV DEPLOY_REGION

/opt/homebrew/bin/bash modules/01-variables-environment/01-source-vs-execution/deployment-config.sh

printf '\n===== CHECK PARENT SHELL =====\n'

printf 'DEPLOY_ENV: %s\n' "${DEPLOY_ENV:-NOT DEFINED}"
printf 'DEPLOY_REGION: %s\n' "${DEPLOY_REGION:-NOT DEFINED}"