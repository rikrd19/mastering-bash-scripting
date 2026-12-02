#!/usr/bin/env bash

execution_date=$(date)
#Note: $USER or $LOGNAME are faster env vars, but whoami is more reliable if using sudo.
execution_user="$(whoami)"
# execution_user="$USER"    # Alternative (environment variable)
# execution_user="$LOGNAME" # Alternative (login name)


printf '\n==== EXECUTION INFORMATION =====\n'
printf 'Execution date: %s\n' "$execution_date"
printf 'Execution user: %s\n' "$execution_user" 


current_date=$(date)
printf 'Current date: %s\n' "$current_date"
current_date=(date)
printf 'Current date: %s\n' "$current_date"