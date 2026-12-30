#!/usr/bin/env bash

if [[ -n "${LIBRARY_LOADED:-}" ]]; then
    return 0
fi

LIBRARY_LOADED=1

printf 'Initializing library...\n'

LIBRARY_VERSION="1.0.0"

print_library_version() {
    printf 'Library version: %s\n' "$LIBRARY_VERSION"
}
