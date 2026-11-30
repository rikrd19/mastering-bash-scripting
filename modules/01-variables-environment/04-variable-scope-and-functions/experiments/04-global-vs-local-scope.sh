#!/usr/bin/env bash

# Global vs Local Variables
# Global variables are accessible from anywhere in the script
# Local variables are only accessible within the function they are defined in
# Variables shadowing occurs when a local variable has the same name as a global variable, and the local variable takes precedence within its scope.

environment="development"

deploy_application() {
    local environment="production"

    printf 'Inside function: %s\n' "$environment"
}

deploy_application

printf 'Outside function: %s\n' "$environment"