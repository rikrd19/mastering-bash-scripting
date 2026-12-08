#!/usr/bin/env bash

set -e

printf 'Step 1: Starting validation...\n'

if ls /directory_that_does_not_exist; then
    printf 'Directory exists.\n'
else
    printf 'Directory validation failed.\n'
fi

printf 'Step 2: Script continues executing.\n'