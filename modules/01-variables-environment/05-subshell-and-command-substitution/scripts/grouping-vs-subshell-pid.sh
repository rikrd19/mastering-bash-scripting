#!/usr/bin/env bash

printf 'Parent BASHPID: %s\n' "$BASHPID"

{
    printf 'Command group BASHPID: %s\n' "$BASHPID"
}

(
    printf 'Subshell BASHPID: %s\n' "$BASHPID"
)