#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/27-library-a.sh"
source "$SCRIPT_DIR/27-library-b.sh"

library_a_get_version
library_b_get_version

printf 'Library A version: %s\n' "$LIBRARY_A_VERSION"
printf 'Library B version: %s\n' "$LIBRARY_B_VERSION"
