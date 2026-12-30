#!/usr/bin/env bash

if [[ -n "${LOGGING_LIBRARY_LOADED:-}" ]]; then
    return 0
fi

LOGGING_LIBRARY_LOADED=1

logging_info() {
    printf '[INFO] %s\n' "$1"
}

logging_error() {
    printf '[ERROR] %s\n' "$1" >&2
}

logging_warning() {
    printf '[WARNING] %s\n' "$1" >&2
}

