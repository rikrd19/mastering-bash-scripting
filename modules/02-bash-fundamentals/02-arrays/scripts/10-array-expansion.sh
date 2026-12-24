#!/usr/bin/env bash

set -euo pipefail

SERVERS=(
    "web server 01"
    "database server 01"
    "cache server 01"
)

# Quoted "${SERVERS[@]}" preserves each array element as a separate word.
printf '%s\n' 'Expansion using @:'

for server in "${SERVERS[@]}"; do
    printf 'Server: <%s>\n' "$server"
done

# Quoted "${SERVERS[*]}" joins all elements into a single word using the first character of IFS.
printf '\n%s\n' 'Expansion using *:'

for server in "${SERVERS[*]}"; do
    printf 'Server: <%s>\n' "$server"
done

# Inspect the current IFS value (Internal Field Separator) in quoted form.
printf '\n==== Current IFS value ====\n'
printf '%q\n' "$IFS"