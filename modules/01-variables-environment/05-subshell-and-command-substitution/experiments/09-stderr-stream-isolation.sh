#!/usr/bin/env bash

/opt/homebrew/bin/bash <<'BASH'

RESULT="$(printf 'Hello DevOps' >&2)"

printf '\nCaptured value: <%s>\n' "$RESULT"

BASH