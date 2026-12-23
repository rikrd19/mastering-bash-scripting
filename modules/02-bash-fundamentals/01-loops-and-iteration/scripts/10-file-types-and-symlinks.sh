#!/usr/bin/env bash

# Directory Inspector
# -------------------
# Iterates over a directory and classifies each entry by type:
# symbolic link, regular file, directory, or other.
#
# Usage:
#   ./10-file-types-and-symlinks.sh [directory]
#
# Defaults to the current working directory if no argument is provided.
#
# Requirements: GNU Bash 4+

set -euo pipefail

# ------------------------------------------------------------------
# Shell behavior configuration
# ------------------------------------------------------------------

# nullglob: expand unmatched globs to zero items instead of literal text.
# dotglob: include hidden files (dotfiles such as .env, .gitignore) in '*'.
shopt -s nullglob dotglob

# ------------------------------------------------------------------
# User input & fail-fast validation
# ------------------------------------------------------------------

TARGET_DIRECTORY="${1:-.}"

if [[ ! -d "$TARGET_DIRECTORY" ]]; then
    printf 'ERROR: Directory does not exist: %s\n' \
        "$TARGET_DIRECTORY" >&2
    exit 1
fi

printf 'Inspecting directory: %s\n\n' "$TARGET_DIRECTORY"

# ------------------------------------------------------------------
# Directory traversal
# ------------------------------------------------------------------

for entry in "$TARGET_DIRECTORY"/*; do
    # Test order is critical:
    # Check -L before -f and -d because a symlink pointing to a regular
    # file or directory also satisfies -f or -d.

    if [[ -L "$entry" ]]; then
        printf 'Symbolic link: %s\n' "${entry##*/}"
    elif [[ -f "$entry" ]]; then
        printf 'Regular file: %s\n' "${entry##*/}"
    elif [[ -d "$entry" ]]; then
        printf 'Directory: %s\n' "${entry##*/}"
    else
        printf 'Other type: %s\n' "${entry##*/}"
    fi
done

printf '\nDirectory inspection completed.\n'
