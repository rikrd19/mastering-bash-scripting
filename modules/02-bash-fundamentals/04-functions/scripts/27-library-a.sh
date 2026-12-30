#!/usr/bin/env bash

LIBRARY_A_VERSION="1.0.0"

library_a_get_version() {
    printf 'Library A version: %s\n' "$LIBRARY_A_VERSION"
}
