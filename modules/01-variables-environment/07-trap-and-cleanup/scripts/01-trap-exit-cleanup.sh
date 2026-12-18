#!/usr/bin/env bash

cleanup() {
    printf 'Cleaning up resources...\n'
}

trap cleanup EXIT

printf 'Starting deployment...\n'
printf 'Deployment completed.\n'