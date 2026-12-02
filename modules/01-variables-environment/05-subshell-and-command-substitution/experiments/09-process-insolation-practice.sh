#!/usr/bin/env bash

deployment_status="pending"

(
    deployment_status="completed"
    printf 'Inside subshell: deployment_status: %s\n' "$deployment_status"
)

printf 'Outside subshell: deployment_status: %s\n' "$deployment_status"