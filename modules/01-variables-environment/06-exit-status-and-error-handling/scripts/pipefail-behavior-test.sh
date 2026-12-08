#!/usr/bin/env bash

set -e

printf 'Starting pipeline without pipefail...\n'

# Without 'set -o pipefail', Bash only checks the exit status of the last command ('cat' -> 0),
# silently hiding the failure of 'ls'.
ls /directory_that_does_not_exist | cat

printf 'Pipeline completed (upstream failure was hidden!).\n'