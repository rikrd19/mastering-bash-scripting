#!/usr/bin/env bash

set -euo pipefail

APPLICATION="${1:-payment-api}"
ENVIRONMENT="${2:-development}"

printf 'Application: %s\n' "$APPLICATION"
printf 'Environment: %s\n' "$ENVIRONMENT"
