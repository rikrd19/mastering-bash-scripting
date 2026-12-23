#!/usr/bin/env bash

set -euo pipefail

shopt -s nullglob dotglob

TARGET_DIRECTORY="${1:-.}" # 1. Target directory to inspect (defaults to current directory)

if [[ ! -d "$TARGET_DIRECTORY" ]]; then # 2. Verify that the directory exists
    printf 'ERROR: Directory does not exist: %s\n' \
        "$TARGET_DIRECTORY" >&2
    exit 1 # 3. Abort if the path is not a valid directory
fi

printf 'Inspecting directory: %s\n\n' "$TARGET_DIRECTORY"

for file in "$TARGET_DIRECTORY"/*; do # 4. Iterate over all entries in the directory
    if [[ ! -f "$file" ]]; then       # 5. Skip non-regular files (such as subdirectories)
        continue
    fi
    printf 'File: %s\n' "${file##*/}" # 6. Print only the basename
done

printf '\nFile inspection completed.\n'
