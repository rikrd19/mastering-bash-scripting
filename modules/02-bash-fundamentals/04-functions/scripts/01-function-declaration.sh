#!/usr/bin/env bash

set -euo pipefail

greet() {
    printf 'Hello from a Bash function.\n'
}

printf 'Starting script execution.\n'

greet

printf 'Script execution completed.\n'