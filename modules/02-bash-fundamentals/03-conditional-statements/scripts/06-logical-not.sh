#!/usr/bin/env bash

set -euo pipefail

SERVICE_STATUS="running"

if [[ ! "$SERVICE_STATUS" == "running" ]]; then
    printf 'Service is not running.\n'
else
    printf 'Service is running.\n'
fi
