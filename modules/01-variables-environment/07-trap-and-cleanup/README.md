# Laboratory 07: Traps, Signal Handling, and Cleanup

## Overview

This laboratory covers how to make Bash automation scripts **resilient, observable, and leak-free** using `trap`, POSIX signal handling (`EXIT`, `ERR`, `INT`, `TERM`), safe temporary file management with `mktemp`, and structured function error propagation.

In real DevOps and DevSecOps environments, scripts are routinely interrupted by operators (`Ctrl+C`), terminated by orchestrators or CI runners (`SIGTERM`), or aborted by unexpected failures. Proper `trap` design guarantees that temporary files, locks, and resources are always released cleanly and that failures report actionable diagnostics.

## Learning Objectives

By completing this laboratory, you will be able to:

- Register guaranteed cleanup handlers using `trap cleanup EXIT`.
- Create and safely remove temporary files using `mktemp` without leaving orphan files behind.
- Handle user interruptions (`SIGINT` → exit `130`) and external termination requests (`SIGTERM` → exit `143`) gracefully.
- Capture diagnostic context on failure (`$?`, `$LINENO`, `$BASH_COMMAND`) using `trap ... ERR`.
- Understand why `set -E` (`errtrace`) is required for `ERR` traps to fire inside functions and subshells.
- Combine `ERR` error reporting with `EXIT` cleanup in a single execution lifecycle.
- Propagate function failures cleanly via `return` before escalating to script termination.
- Validate CLI arguments **before** allocating temporary resources or registering error traps.

## 1. Guaranteed Cleanup with `trap ... EXIT`

The `EXIT` pseudo-signal fires whenever the script finishes—whether it exits normally (`0`), fails under `set -e`, or terminates via a signal handler (`exit 130` / `exit 143`):

```bash
TEMP_FILE=""

cleanup() {
    if [[ -n "${TEMP_FILE:-}" && -f "$TEMP_FILE" ]]; then
        rm -f "$TEMP_FILE"
    fi
}

trap cleanup EXIT
TEMP_FILE=$(mktemp)
```

Registering `trap cleanup EXIT` immediately around `mktemp` guarantees that no failure between resource allocation and script completion can leak temporary files.

**Scripts:**
- `scripts/01-trap-exit-cleanup.sh`
- `scripts/02-trap-temp-file-cleanup.sh`

## 2. Signal Handling (`SIGINT` and `SIGTERM`)

Standard POSIX exit codes for signals follow the convention `128 + signal_number`:

| Signal | Number | Trigger | Standard Exit Code |
|---|---|---|---|
| `SIGINT` (`INT`) | `2` | User presses `Ctrl+C` | `130` (`128 + 2`) |
| `SIGTERM` (`TERM`) | `15` | `kill <pid>`, Docker/Kubernetes stop, CI timeout | `143` (`128 + 15`) |

When `handle_interrupt` calls `exit 130` or `handle_termination` calls `exit 143`, Bash automatically invokes the registered `EXIT` cleanup handler before terminating.

**Scripts:**
- `scripts/03-trap-sigint-interruption.sh`
- `scripts/04-trap-sigterm-termination.sh`

## 3. Diagnostic Error Reporting (`trap ... ERR` and `set -E`)

Using single quotes when registering the `ERR` trap ensures `$?`, `$LINENO`, and `$BASH_COMMAND` are evaluated **at failure time**, not at registration time:

```bash
set -Eeuo pipefail

error_handler() {
    local exit_code="$1"
    local line_number="$2"
    local failed_command="$3"

    printf '\nERROR DETECTED\n' >&2
    printf 'Exit code: %s\n' "$exit_code" >&2
    printf 'Line number: %s\n' "$line_number" >&2
    printf 'Failed command: %s\n' "$failed_command" >&2
}

trap 'error_handler "$?" "$LINENO" "$BASH_COMMAND"' ERR
```

> [!IMPORTANT]
> Always include `-E` (`set -o errtrace`) alongside `set -euo pipefail` whenever using `trap ... ERR`. Without `-E`, functions do not inherit the `ERR` trap.

**Scripts:**
- `scripts/05-trap-err-error-reporting.sh`
- `scripts/06-trap-err-and-exit-cleanup.sh`

## 4. Structured Error Propagation & Integrated Deployment Workflow

Helper functions should report failures to `stderr` and return non-zero (`return 1`), allowing higher-level orchestration (`prepare_deployment`, `main`) to decide how to react.

In the final integrated script (`scripts/10-integrated-deployment-validate-cli.sh`), **CLI validation executes before resource creation**:
- Invalid or missing CLI arguments exit immediately with status `2` (usage error) without creating temporary files or triggering `ERR`/`EXIT` cleanup noise.
- Valid invocations (`success` or `failure`) register `EXIT`, `ERR`, `INT`, and `TERM` traps, create the temporary resource, execute the 3-step workflow, and guarantee cleanup in every outcome.

**Scripts:**
- `scripts/07-return-vs-exit-error-handling.sh`
- `scripts/08-function-error-propagation.sh`
- `scripts/09-integrated-deployment-error-handling.sh`
- `scripts/10-integrated-deployment-validate-cli.sh`

## Laboratory Structure

```text
07-trap-and-cleanup/
├── README.md
└── scripts/
    ├── 01-trap-exit-cleanup.sh
    ├── 02-trap-temp-file-cleanup.sh
    ├── 03-trap-sigint-interruption.sh
    ├── 04-trap-sigterm-termination.sh
    ├── 05-trap-err-error-reporting.sh
    ├── 06-trap-err-and-exit-cleanup.sh
    ├── 07-return-vs-exit-error-handling.sh
    ├── 08-function-error-propagation.sh
    ├── 09-integrated-deployment-error-handling.sh
    └── 10-integrated-deployment-validate-cli.sh
```

## Validation

Run syntax checks across all 10 scripts from the repository root:

```bash
for script in modules/01-variables-environment/07-trap-and-cleanup/scripts/*.sh; do
    bash -n "$script" && printf 'OK: %s\n' "$script"
done
```

Test the final integrated CLI script across all three execution paths:

```bash
# 1. Invalid CLI usage (expected exit 2, no temp file created)
./modules/01-variables-environment/07-trap-and-cleanup/scripts/10-integrated-deployment-validate-cli.sh invalid

# 2. Successful workflow (expected exit 0, temp file cleaned up)
./modules/01-variables-environment/07-trap-and-cleanup/scripts/10-integrated-deployment-validate-cli.sh success

# 3. Simulated failure (expected exit 1, ERR diagnostic + temp file cleaned up)
./modules/01-variables-environment/07-trap-and-cleanup/scripts/10-integrated-deployment-validate-cli.sh failure
```

## Best Practices

- Always quote trap expressions (`trap 'error_handler "$?" "$LINENO" "$BASH_COMMAND"' ERR`) so variables expand when the trap fires, not when registered.
- Use `set -Eeuo pipefail` whenever combining strict mode with `trap ... ERR` inside functions.
- Validate CLI arguments **before** calling `mktemp` or allocating external resources.
- Guard cleanup checks against `set -u` using `[[ -n "${TEMP_FILE:-}" && -f "$TEMP_FILE" ]]`.
- Return standard POSIX exit codes: `0` (success), `1` (runtime error), `2` (CLI usage error), `130` (`SIGINT`), `143` (`SIGTERM`).

## Validation Checklist

- [ ] `trap cleanup EXIT` executes on both normal completion and error exits.
- [ ] Temporary files created with `mktemp` are reliably removed on exit.
- [ ] `SIGINT` (`Ctrl+C`) exits cleanly with status `130` and triggers cleanup.
- [ ] `SIGTERM` (`kill`) exits cleanly with status `143` and triggers cleanup.
- [ ] `trap ... ERR` with `set -Eeuo pipefail` reports exit code, line number, and failing command.
- [ ] Function errors propagate cleanly via `return` through `main`.
- [ ] Invalid CLI arguments fail fast with exit status `2` without allocating resources.
- [ ] All 10 scripts pass `bash -n` syntax validation.
