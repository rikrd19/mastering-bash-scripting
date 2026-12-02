#!/usr/bin/env bash

status="pending"

{
    status="completed" # This change will affect the variable global in the current shell, not a subshell.
}

printf 'After command group: %s\n' "$status"

status="pending"

(
    status="failed"
)

printf 'After subshell: %s\n' "$status"