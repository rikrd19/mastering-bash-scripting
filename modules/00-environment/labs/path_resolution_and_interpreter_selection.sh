#!/usr/bin/env bash

set -u

printf '\n===== CREATE ISOLATED TEST ENVIRONMENT =====\n'

if ! LAB_DIR="$(mktemp -d)"; then
    printf 'ERROR: Could not create temporary directory.\n' >&2
    exit 1
fi

cleanup() {
    if [[ -n "${LAB_DIR:-}" && -d "$LAB_DIR" ]]; then
        rm -rf "$LAB_DIR"
    fi
}

trap cleanup EXIT

mkdir -p "$LAB_DIR/bash-a" "$LAB_DIR/bash-b" || {
    printf 'ERROR: Could not create test directories.\n' >&2
    exit 1
}

cat > "$LAB_DIR/bash-a/bash" <<'SCRIPT'
#!/bin/sh
printf 'Interpreter selected: BASH-A\n'
SCRIPT

cat > "$LAB_DIR/bash-b/bash" <<'SCRIPT'
#!/bin/sh
printf 'Interpreter selected: BASH-B\n'
SCRIPT

chmod +x "$LAB_DIR/bash-a/bash" "$LAB_DIR/bash-b/bash" || {
    printf 'ERROR: Could not set executable permissions.\n' >&2
    exit 1
}

printf '\n===== PATH ORDER: A BEFORE B =====\n'
PATH="$LAB_DIR/bash-a:$LAB_DIR/bash-b:/usr/bin:/bin" \
    /usr/bin/env bash

printf '\n===== PATH ORDER: B BEFORE A =====\n'
PATH="$LAB_DIR/bash-b:$LAB_DIR/bash-a:/usr/bin:/bin" \
    /usr/bin/env bash

printf '\n===== CLEANUP =====\n'
printf 'Temporary test environment will be removed on exit.\n'
