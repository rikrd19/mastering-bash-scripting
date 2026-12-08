#!/usr/bin/env bash

set -e

printf 'Step 1: Starting validation...\n'

ls /directory_that_does_not_exist && {
    printf 'SUCCESS: File exists.\n'
} || {
    printf 'ERROR: File does not exist.\n'
}

printf 'Step 2: Validation completed.\n'