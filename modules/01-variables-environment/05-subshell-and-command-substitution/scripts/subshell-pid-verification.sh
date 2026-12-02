#!/usr/bin/env bash

printf 'Parent PID: %s\n' "$$"
printf 'Parent BASHPID: %s\n' "$BASHPID"

(
    printf 'Subshell PID ($$): %s\n' "$$"
    printf 'Subshell BASHPID: %s\n' "$BASHPID"
)