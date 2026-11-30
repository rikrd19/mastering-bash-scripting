#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

if mkdir -p /tmp/bash-deployment-lab; then
    printf '%s\n' "SUCCESS: Directory is available."
else
    printf '%s\n' "ERROR: Could not ensure directory exists." >&2
fi

BASH