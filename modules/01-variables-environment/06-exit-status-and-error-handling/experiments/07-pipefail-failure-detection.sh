#!/usr/bin/env bash

set -e
set -o pipefail

printf 'Step 1: Starting pipeline...\n'

ls /directory_that_does_not_exist | grep "root"

printf 'Step 2: Pipeline completed.\n'