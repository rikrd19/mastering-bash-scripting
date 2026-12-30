#!/usr/bin/env bash
set -euo pipefail

printf '%s\n' "--- Default value with :- ---"

ENVIRONMENT="${ENVIRONMENT:-development}"
printf 'Environment: %s\n' "$ENVIRONMENT"

printf '\n%s\n' "--- Default value with - ---"

REGION="${REGION-europe-west1}"
printf 'Region: %s\n' "$REGION"

printf '\n%s\n' "--- Default assignment with := ---"

APPLICATION="${APPLICATION:=payment-api}"
printf 'Application: %s\n' "$APPLICATION"

printf '\n%s\n' "--- Alternative value with :+ ---"

DEBUG="${DEBUG:+enabled}"
printf 'Debug: %s\n' "${DEBUG:-disabled}"

