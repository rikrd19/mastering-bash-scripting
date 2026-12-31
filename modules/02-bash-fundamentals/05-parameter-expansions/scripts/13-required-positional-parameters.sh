#!/usr/bin/env bash

set -euo pipefail

APPLICATION="${1:?ERROR: Application name is required.}"
ENVIRONMENT="${2:?ERROR: Deployment environment is required.}"

printf 'Application: %s\n' "$APPLICATION"
printf 'Environment: %s\n' "$ENVIRONMENT"
