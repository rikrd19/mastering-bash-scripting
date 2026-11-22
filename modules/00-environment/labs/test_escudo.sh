#!/usr/bin/env bash

set -euo pipefail

printf '%s\n' "Step 1: This message is displayed."
command_that_does_not_exist
printf '%s\n' "Step 2: This message must never be displayed."