#!/usr/bin/env bash

if (( BASH_VERSINFO[0] < 4 )); then
    printf '%s\n' "ERROR: Bash 4 or higher is required." >&2
    exit 1
fi

printf 'Bash version: %s detected. Continuing.\n' "$BASH_VERSION"