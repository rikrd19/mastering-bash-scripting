#!/usr/bin/env bash

printf '\n===== DEFINE PARENT ENVIRONMENT =====\n'

export DEPLOY_ENV="production"

printf 'Parent before child: %s\n' "$DEPLOY_ENV"

printf '\n===== MODIFY VARIABLE IN CHILD BASH =====\n'

/opt/homebrew/bin/bash -c '
    DEPLOY_ENV="staging"
    printf "Child after modification: %s\n" "$DEPLOY_ENV"
'

printf '\n===== CHECK PARENT AFTER CHILD EXIT =====\n'

printf 'Parent after child: %s\n' "$DEPLOY_ENV"
