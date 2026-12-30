#!/usr/bin/env bash

print_status() {
    printf 'Status: %s\n' "$1"
}

main() {
    printf 'Library loaded.\n'
    print_status "Ready"
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
    main "$@"
fi