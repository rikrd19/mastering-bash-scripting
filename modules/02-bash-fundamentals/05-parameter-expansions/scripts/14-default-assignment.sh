#!/usr/bin/env bash

set -euo pipefail

APPLICATION="${1:-}"
APPLICATION="${APPLICATION:=payment-api}"

printf 'Application: %s\n' "$APPLICATION"
