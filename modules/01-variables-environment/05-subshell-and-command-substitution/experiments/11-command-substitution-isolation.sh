#!/usr/bin/env bash

deployment_status="pending"

command_output=$(
    deployment_status="completed"
    printf '%s\n' "$deployment_status"
)

printf 'Command output: %s\n' "$command_output"
printf 'Parent variable: %s\n' "$deployment_status"