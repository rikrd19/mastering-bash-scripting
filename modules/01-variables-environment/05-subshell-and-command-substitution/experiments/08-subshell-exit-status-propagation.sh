#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

RESULT="$(command_that_does_not_exist)"

printf 'RESULT: <%s>\n' "$RESULT"
printf 'STATUS: %s\n' "$?"

BASH