#!/usr/bin/env bash

set -euo pipefail

DEFAULT_VALUE="payment-api"

VALUE_WITH_COLON="${1:-$DEFAULT_VALUE}"
VALUE_WITHOUT_COLON="${1-$DEFAULT_VALUE}"

printf 'Original argument: <%s>\n' "${1-}"
printf 'Using colon: <%s>\n' "$VALUE_WITH_COLON"
printf 'Without colon: <%s>\n' "$VALUE_WITHOUT_COLON"
