#!/usr/bin/env bash

set -euo pipefail
shopt -s nullglob

printf 'Inspecting shell scripts in current directory...\n\n'

# Iterate over all .sh files in the current working directory and verify
# that each entry is a regular file before processing it.
for file in *.sh; do
    if [[ -f "$file" ]]; then
        printf 'Script found: %s\n' "$file"
    fi
done
