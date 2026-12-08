#!/usr/bin/env bash

set -e

printf 'Step 1\n'

ls /directory_that_does_not_exist || {
    printf 'ERROR: Directory does not exist.\n'
}

printf 'Step 2\n'