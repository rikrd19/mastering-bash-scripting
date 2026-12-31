#!/usr/bin/env bash

set -euo pipefail

APPLICATION="payment-api-payment"

printf 'Original value: %s\n' "$APPLICATION"

FIRST_REPLACEMENT="${APPLICATION/payment/billing}"
ALL_REPLACEMENTS="${APPLICATION//payment/billing}"

printf 'First replacement: %s\n' "$FIRST_REPLACEMENT"
printf 'All replacements: %s\n' "$ALL_REPLACEMENTS"
