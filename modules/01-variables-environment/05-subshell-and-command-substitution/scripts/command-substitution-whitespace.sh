#!/usr/bin/env bash

result=$(printf '  deployment completed   \n\n')

printf 'Captured value: >%s<\n' "$result"
printf 'Character count: %s\n' "${#result}"