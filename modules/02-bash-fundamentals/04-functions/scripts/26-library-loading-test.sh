#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/26-library-loading-demo.sh"
source "$SCRIPT_DIR/26-library-loading-demo.sh"
source "$SCRIPT_DIR/26-library-loading-demo.sh"

print_library_version
