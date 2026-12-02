#!/usr/bin/env bash

printf '===== STDOUT CAPTURE =====\n'

result=$(grep "root" /etc/passwd 2>&1)

printf '%s\n' "$result"

printf '\n===== STDERR CAPTURE =====\n'

result=$(grep "root" /nonexistent/file 2>&1)

printf '%s\n' "$result"