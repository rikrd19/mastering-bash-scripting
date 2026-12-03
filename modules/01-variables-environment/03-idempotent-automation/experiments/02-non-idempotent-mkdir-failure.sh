#!/usr/bin/env bash

# Non-Idempotent Directory Creation
# Demonstrates how plain 'mkdir' (without -p) fails when the target directory already exists.

TEST_DIR="/tmp/bash-deployment-lab"

# Ensure a clean starting state
rm -rf "$TEST_DIR"

printf '%s\n' "===== FIRST EXECUTION (DIRECTORY DOES NOT EXIST) ====="
if mkdir "$TEST_DIR"; then
    printf '%s\n' "SUCCESS: Directory created."
else
    printf '%s\n' "ERROR: Could not create directory." >&2
fi

printf '\n%s\n' "===== SECOND EXECUTION (NON-IDEMPOTENT FAILURE) ====="
if mkdir "$TEST_DIR"; then
    printf '%s\n' "SUCCESS: Directory created."
else
    printf '%s\n' "ERROR: Could not create directory (already exists)." >&2
fi

# Cleanup
rm -rf "$TEST_DIR"
