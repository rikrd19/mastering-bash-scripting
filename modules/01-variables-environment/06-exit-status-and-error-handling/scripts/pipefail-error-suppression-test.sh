#!/usr/bin/env bash

set -e
set -o pipefail

printf 'Starting pipeline...\n'

ls /directory_that_does_not_exist | grep "root" || true

printf 'Pipeline completed.\n'
