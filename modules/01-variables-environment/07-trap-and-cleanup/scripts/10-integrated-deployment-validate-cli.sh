#!/usr/bin/env bash

set -Eeuo pipefail

# Deployment configuration.

APPLICATION="payment-api"
ENVIRONMENT="production"
VERSION="2.5.1"

# Validate command-line arguments before creating resources.
validate_arguments() {
    if [[ "$#" -ne 1 ]]; then
        printf 'Usage: %s [success|failure]\n' "${0##*/}" >&2
        return 2
    fi

    case "$1" in
    success | failure)
        DEPLOYMENT_MODE="$1"
        ;;
    *)
        printf 'ERROR: Invalid deployment mode: %s\n' "$1" >&2
        printf 'Usage: %s [success|failure]\n' "${0##*/}" >&2
        return 2
        ;;
    esac
}

if ! validate_arguments "$@"; then
    exit 2
fi

# Clean up temporary resources.
TEMP_FILE=""

cleanup() {
    printf '\nCLEANUP: Releasing temporary resources...\n'

    if [[ -n "${TEMP_FILE:-}" && -f "$TEMP_FILE" ]]; then
        rm -f "$TEMP_FILE"
        printf 'CLEANUP: Temporary file removed.\n'
    fi
}

# Register EXIT cleanup immediately before creating the temporary resource.
trap cleanup EXIT
TEMP_FILE=$(mktemp)

# Report unexpected errors.
error_handler() {
    local exit_code="$1"
    local line_number="$2"
    local failed_command="$3"

    printf '\nERROR DETECTED\n' >&2
    printf 'Exit code: %s\n' "$exit_code" >&2
    printf 'Line number: %s\n' "$line_number" >&2
    printf 'Failed command: %s\n' "$failed_command" >&2
}

# Handle user interruption.
handle_interrupt() {
    printf '\nWARNING: Deployment interrupted by user (SIGINT).\n'
    exit 130
}

# Handle external termination requests.
handle_termination() {
    printf '\nWARNING: Deployment termination requested (SIGTERM).\n'
    exit 143
}

# Validate deployment configuration.
validate_configuration() {
    printf '\nSTEP 1: Validating deployment configuration...\n'

    if [[ -z "$APPLICATION" || -z "$ENVIRONMENT" || -z "$VERSION" ]]; then
        printf 'ERROR: Deployment configuration is incomplete.\n' >&2
        return 1
    fi

    printf 'Application: %s\n' "$APPLICATION"
    printf 'Environment: %s\n' "$ENVIRONMENT"
    printf 'Version: %s\n' "$VERSION"
}

# Prepare deployment resources.
prepare_deployment() {
    printf '\nSTEP 2: Preparing deployment...\n'

    printf 'Application=%s\n' "$APPLICATION" >"$TEMP_FILE"
    printf 'Environment=%s\n' "$ENVIRONMENT" >>"$TEMP_FILE"
    printf 'Version=%s\n' "$VERSION" >>"$TEMP_FILE"

    printf 'Deployment resources prepared.\n'
}

# Execute deployment.
deploy_application() {
    printf '\nSTEP 3: Executing deployment...\n'

    printf 'Simulating deployment work...\n'
    sleep 5

    if [[ "$DEPLOYMENT_MODE" == "failure" ]]; then
        printf 'Simulating deployment failure...\n'
        false
    fi

    printf 'Application deployed successfully.\n'
}

# Main workflow.
main() {
    printf 'Starting deployment workflow...\n'

    validate_configuration
    prepare_deployment
    deploy_application

    printf '\nDeployment workflow completed successfully.\n'
}

# Register remaining event handlers.
trap 'error_handler "$?" "$LINENO" "$BASH_COMMAND"' ERR
trap handle_interrupt INT
trap handle_termination TERM

# Start the workflow.
main
