#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

printf '%s\n' "Checking deployment configuration..."

if mkdir /tmp/bash-deployment-lab; then
    printf '%s\n' "SUCCESS: Directory created."
else
    printf '%s\n' "ERROR: Could not create directory." >&2
fi

BASH