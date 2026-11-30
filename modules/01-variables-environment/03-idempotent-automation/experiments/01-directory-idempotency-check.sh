#!/usr/bin/env bash

# Idempotent Directory Creation
# Demonstrates that 'mkdir -p' is safe to run repeatedly without failing or altering existing files.

TEST_DIR="/tmp/bash-idempotency-lab"

printf '===== FIRST EXECUTION (CREATING DIRECTORY) =====\n'
if mkdir -p "$TEST_DIR"/{logs,config,backups}; then
    printf 'SUCCESS: Created workspace structure at %s\n' "$TEST_DIR"
else
    printf 'ERROR: Failed to create directories\n' >&2
    exit 1
fi

printf '\n===== CREATING A CANARY FILE =====\n'
touch "$TEST_DIR/config/app.conf"
printf 'File created: %s/config/app.conf\n' "$TEST_DIR"

printf '\n===== SECOND EXECUTION (IDEMPOTENCY VERIFICATION) =====\n'
if mkdir -p "$TEST_DIR"/{logs,config,backups}; then
    printf 'SUCCESS: Re-execution completed safely without error.\n'
else
    printf 'ERROR: Re-execution failed\n' >&2
    exit 1
fi

printf '\n===== VERIFYING EXISTING CONTENT PRESERVATION =====\n'
if [[ -f "$TEST_DIR/config/app.conf" ]]; then
    printf 'SUCCESS: Existing files remained intact and uncorrupted.\n'
fi

# Cleanup
rm -rf "$TEST_DIR"
printf '\nCleanup completed.\n'
