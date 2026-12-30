#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/24-function-library.sh"

main() {

    if [[ "$#" -ne 1 ]]; then
        print_error "Expected exactly one environment argument."
        return 2
    fi

    local environment="$1"

    if validate_environment "$environment"; then
        print_info "Deployment preparation completed."
    else
        print_error "Deployment preparation failed."
        return 1             
    fi
}

main "$@"