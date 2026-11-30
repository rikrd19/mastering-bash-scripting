#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

RESULT="$(printf 'Deployment completed')"
COMMAND_STATUS="$"?

if [[ "$COMMAND_STATUS" -eq 0 ]]; then
    printf 'SUCCESS: %s\n' "$RESULT"
else
    printf 'ERROR: Command failed with status %s\n' "$COMMAND_STATUS" >&2
fi

BASH