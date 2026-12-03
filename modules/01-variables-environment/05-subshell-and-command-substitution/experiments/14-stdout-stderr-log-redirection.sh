#!/usr/bin/env bash

# Standard Output and Standard Error Log Redirection
# Demonstrates redirecting both stdout and stderr to the console and a log file using process substitution and tee.

LOG_FILE="/tmp/deploy-$(date +%Y-%m-%d).log"

log() {
    printf '[%s] %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*" >> "$LOG_FILE"
}

# Redirect both stdout and stderr to tee (screen + log file)
exec > >(tee -a "$LOG_FILE") 2>&1

printf 'Starting deployment...\n'
if ! command_that_may_fail; then
    log "ERROR: Deployment step failed"
fi

printf 'Log file written to: %s\n' "$LOG_FILE"
