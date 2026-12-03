#!/usr/bin/env bash

result=$(printf '  deployment\ncompleted      \n\n')

printf 'Captured output:\n'
printf '%s' "$result"

printf '\n\nCharacter count: %s\n' "${#result}"
