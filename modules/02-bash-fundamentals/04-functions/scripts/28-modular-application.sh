#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/libraries/logging-library.sh"
source "$SCRIPT_DIR/libraries/validation-library.sh"

main() {
    if [[ "$#" -ne 1 ]]; then
        logging_error "Expected exactly one environment argument."
        return 2
    fi

    local environment="$1"

    if validation_check_environment "$environment"; then
        logging_info "Deployment preparation completed."
        return 0
    else
        logging_error "Deployment preparation failed."
        return 1
    fi
}

main "$@"

