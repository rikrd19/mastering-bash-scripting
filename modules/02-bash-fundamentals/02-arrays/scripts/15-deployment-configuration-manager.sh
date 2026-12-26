#!/usr/bin/env bash

set -euo pipefail

# Indexed array: elements are accessed by zero-based numeric position (0, 1, 2).
# Available applications.
APPLICATIONS=(
    "payment-api"
    "user-service"
    "notification-service"
)

# Deployment configuration.
declare -A DEPLOYMENT_CONFIG

DEPLOYMENT_CONFIG[ENVIRONMENT]="production"
DEPLOYMENT_CONFIG[VERSION]="2.5.1"
DEPLOYMENT_CONFIG[REGION]="eu-west-1"

# Display available applications.
show_applications() {
    printf '\nAvailable applications:\n'

    local index

    for index in "${!APPLICATIONS[@]}"; do
        printf '%s. %s\n' \
            "$((index + 1))" "${APPLICATIONS[$index]}"
    done
}

# Update an associative array entry.
update_config() {
    local config_name="$1"
    local key="$2"
    local value="$3"

    local -n config_ref="$config_name"

    config_ref["$key"]="$value"
}

# Validate deployment configuration.
validate_config() {
    local config_name="$1"
    local -n config_ref="$config_name"

    local required_keys=(
        "APPLICATION"
        "ENVIRONMENT"
        "VERSION"
        "REGION"
    )

    local key
    local validation_failed=false

    printf '\nValidating deployment configuration...\n\n'

    for key in "${required_keys[@]}"; do

        if [[ ! -v "config_ref[$key]" ]]; then
            printf 'ERROR: Missing configuration: %s\n' "$key" >&2
            validation_failed=true

        elif [[ -z "${config_ref[$key]}" ]]; then
            printf 'ERROR: Empty configuration: %s\n' "$key" >&2
            validation_failed=true

        else
            printf 'OK: %s\n' "$key"
        fi
    done

    if [[ "$validation_failed" == "true" ]]; then
        return 1
    fi

    return 0
}

# Display deployment configuration.
show_configuration() {
    local config_name="$1"
    local -n config_ref="$config_name"

    local key

    printf '\nDeployment configuration:\n'

    for key in "${!config_ref[@]}"; do
        printf '%s: %s\n' "$key" "${config_ref[$key]}"
    done
}

# Main execution.
main() {
    local application_index

    show_applications

    printf '\nSelect application (1-%s): ' "${#APPLICATIONS[@]}"
    read -r application_index

    if [[ ! "$application_index" =~ ^[1-9][0-9]*$ ]] ||
        ((application_index > ${#APPLICATIONS[@]})); then
        printf 'ERROR: Invalid application selection.\n' >&2
        return 1
    fi

    local application="${APPLICATIONS[$((application_index - 1))]}"

    update_config DEPLOYMENT_CONFIG APPLICATION "$application"

    show_configuration DEPLOYMENT_CONFIG

    if ! validate_config DEPLOYMENT_CONFIG; then
        printf '\nERROR: Deployment configuration is invalid.\n' >&2
        return 1
    fi

    printf '\nSUCCESS: Deployment configuration validated.\n'
    printf 'Ready to deploy %s.\n' "$application"
}

main "$@"
