#!/usr/bin/env bash

printf '\n===== DEFINE A VARIABLE IN ZSH =====\n'

DEPLOY_ENV="production"

printf 'Parent shell: DEPLOY_ENV=%s\n' "$DEPLOY_ENV"

printf '\n===== READ VARIABLE FROM CHILD BASH =====\n'

/opt/homebrew/bin/bash -c '
    printf "Child Bash: DEPLOY_ENV=%s\n" "${DEPLOY_ENV:-NOT DEFINED}"
'

printf '\n===== RETURN TO PARENT SHELL =====\n'

printf 'Parent shell: DEPLOY_ENV=%s\n' "$DEPLOY_ENV"