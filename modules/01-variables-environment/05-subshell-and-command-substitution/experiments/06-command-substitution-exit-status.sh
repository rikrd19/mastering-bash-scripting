#!/usr/bin/env bash

RESULT="$(command_that_does_not_exist)"

printf 'Captured result: %s\n' "$RESULT"
printf 'Exit status: %s\n' "$?" # the first printf will substitute exit status of the command substitution (127) with the exit status of the printf command (0)



printf '\n===== COMMAND SUBSTITUTION EXIT STATUS IMMEDIATE  =====\n'

RESULT="$(command_that_does_not_exist)"
STATUS=$?  # Capture the exit status of the previous command substitution(127)

printf 'Captured result: %s\n' "$RESULT"
printf 'Exit status: %s\n' "$STATUS" # print the captured exit status of the command substitution (127)