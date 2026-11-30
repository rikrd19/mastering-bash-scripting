#!/usr/bin/env bash

# Dinamic Scoping Example

show_environment() {
    printf 'Environment: %s\n' "$environment"
}

deploy_application() {
    local environment="production"
   
   show_environment

}

deploy_application

show_environment