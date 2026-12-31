#!/usr/bin/env bash

set -euo pipefail

APPLICATION="payment-api"
MIXED_VALUE="PAYMENT-API-v2"

printf 'Original application: %s\n' "$APPLICATION"
printf 'First matching character uppercase: %s\n' "${APPLICATION^p}"
printf 'All matching characters uppercase: %s\n' "${APPLICATION^^p}"

printf '\nOriginal mixed value: %s\n' "$MIXED_VALUE"
printf 'First matching character lowercase: %s\n' "${MIXED_VALUE,P}"
printf 'All matching characters lowercase: %s\n' "${MIXED_VALUE,,A}"
