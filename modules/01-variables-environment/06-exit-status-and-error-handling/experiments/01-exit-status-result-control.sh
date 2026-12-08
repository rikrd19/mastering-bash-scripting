#!/usr/bin/env bash

bash -c 'exit 0'
printf 'Exit status: %s\n' "$?"

bash -c 'exit 1'
printf 'Exit status: %s\n' "$?"