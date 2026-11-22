#!/usr/bin/env bash

printf '%s\n' "===== SYSTEM CHECK ====="

printf 'User: %s\n' "$(whoami)"
printf 'Working directory: %s\n' "$PWD"
printf 'Bash version: %s\n' "$BASH_VERSION"

printf '%s\n' "===== CHECK COMPLETED ====="
