#!/usr/bin/env bash
set -euo pipefail

FILE_PATH="/opt/app/releases/payment-api.tar.gz"
FILE_NAME="payment-api.tar.gz"

printf '%s\n' "--- Prefix Removal ---"

printf 'Original path: %s\n' "$FILE_PATH"
printf 'Shortest prefix removal: %s\n' "${FILE_PATH#*/}"
printf 'Longest prefix removal: %s\n' "${FILE_PATH##*/}"

printf '\n%s\n' "--- Suffix Removal ---"

printf 'Original filename: %s\n' "$FILE_NAME"
printf 'Shortest suffix removal: %s\n' "${FILE_NAME%.*}"
printf 'Longest suffix removal: %s\n' "${FILE_NAME%%.*}"

printf '\n%s\n' "--- Combined Operations ---"

BASENAME="${FILE_PATH##*/}"
EXTENSION="${FILE_NAME##*.}"

printf 'Basename: %s\n' "$BASENAME"
printf 'Extension: %s\n' "$EXTENSION"

