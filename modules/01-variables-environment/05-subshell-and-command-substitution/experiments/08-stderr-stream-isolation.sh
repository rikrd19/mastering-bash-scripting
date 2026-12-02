#!/usr/bin/env bash

RESULT="$(printf 'Hello DevOps' >&2)"
RESULT="$(printf 'Hello DevOps' 2>&1)"

printf '\nCaptured value: <%s>\n' "$RESULT"

printf '\n==== STDERR STREAM ISOLATION =====\n'

# Command substitution captures stdout, but not stderr. To capture stderr, we can redirect it to stdout using 2>&1.
RESULT="$(printf 'Hello DevOps' 2>&1)"

printf '\nCaptured value: <%s>\n' "$RESULT"