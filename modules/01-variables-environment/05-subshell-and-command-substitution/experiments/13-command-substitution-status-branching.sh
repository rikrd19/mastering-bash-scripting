#!/usr/bin/env bash

# Command Substitution Exit Status Branching
# Demonstrates persisting $? into a variable immediately after $(...) for both failure and success cases.

printf '===== FAILURE CASE =====\n'
RESULT="$(false)"
COMMAND_STATUS="$?"

if [[ "$COMMAND_STATUS" -eq 0 ]]; then
    printf 'SUCCESS: %s\n' "$RESULT"
else
    printf 'ERROR: Command failed with status %s\n' "$COMMAND_STATUS" >&2
fi

printf '\n===== SUCCESS CASE =====\n'
RESULT="$(printf 'Deployment completed')"
COMMAND_STATUS="$?"

if [[ "$COMMAND_STATUS" -eq 0 ]]; then
    printf 'SUCCESS: %s\n' "$RESULT"
else
    printf 'ERROR: Command failed with status %s\n' "$COMMAND_STATUS" >&2
fi
