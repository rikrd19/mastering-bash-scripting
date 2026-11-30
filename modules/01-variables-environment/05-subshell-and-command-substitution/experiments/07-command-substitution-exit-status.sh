#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

RESULT="$(command_that_does_not_exist)"

printf 'Captured result: %s\n' "$RESULT"
printf 'Exit status: %s\n' "$?"

BASH