#!/usr/bin/env bash
set -euo pipefail

# Verify that the referenced array contains at least one element.
# Returns 1 if empty; otherwise succeeds with implicit exit status 0.
validate_array_not_empty() {
    local array_name="$1"
    local -n array_ref="$array_name"

    if [[ "${#array_ref[@]}" -eq 0 ]]; then
        printf 'ERROR: Application list cannot be empty.\n' >&2
        return 1
    fi
}

# Validate every element via nameref (fail-fast on the first invalid entry).
# Naming rule: must start with a lowercase letter, followed by lowercase letters, digits, or hyphens.
validate_application_names() {
    local array_name="$1"
    local -n array_ref="$array_name"

    local application

    for application in "${array_ref[@]}"; do
        if [[ -z "$application" ]]; then
            printf 'ERROR: Application name cannot be empty.\n' >&2
            return 1
        fi

        if [[ ! "$application" =~ ^[a-z][a-z0-9-]*$ ]]; then
            printf 'ERROR: Invalid application name: %s\n' "$application" >&2
            return 1
        fi
    done
}

# Orchestrate validators sequentially; stop immediately if Step 1 fails.
validate_deployment() {
    local array_name="$1"

    printf 'Step 1: Checking application list...\n'

    if ! validate_array_not_empty "$array_name"; then
        printf 'ERROR: Application list validation failed.\n' >&2
        return 1
    fi

    printf 'Step 2: Checking application names...\n'

    if ! validate_application_names "$array_name"; then
        printf 'ERROR: Application names validation failed.\n' >&2
        return 1
    fi

    printf 'Deployment validation successful.\n'
    return 0
}

# Perform deployment only (no validation or orchestration logic).
deploy_applications() {
    local array_name="$1"
    local -n array_ref="$array_name"

    local application

    for application in "${array_ref[@]}"; do
        printf 'Deploying application: %s\n' "$application"
    done
}

# Entry point: initialize data, run orchestrated validation, and deploy if valid.
main() {
    local -a applications=(
        "payment-api"
        "user-service"
        "notification-service"
    )

    if validate_deployment applications; then
        deploy_applications applications
    else
        printf 'Deployment aborted.\n' >&2
        return 1
    fi
}

main "$@"

