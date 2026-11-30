#!/usr/bin/env bash

# This script demonstrates explicit parameter passing in bash functions.

environment="development"

show_environment() {
    local environment="$1"
  printf 'Environment: %s\n' "$environment"
 
}

deploy_application() {
    local environment="production"
    show_environment "$environment"  

}

deploy_application

show_environment "$environment"