#!/usr/bin/env bash

# Example of nesting command substitution not using backticks

result=$(printf '%s\n' "$(whoami) $(hostname) $(date)")
printf 'Captured output:\n%s\n' "$result"

printf '\n=============================================\n\n'

# Example of nesting command substitution using backticks and the modern syntax
date_new=$(date)
date_legacy=`date`

printf 'Modern syntax: %s\n' "$date_new"
printf 'Legacy syntax: %s\n' "$date_legacy"

