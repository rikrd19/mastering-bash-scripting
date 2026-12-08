# Laboratory 06: Exit Status and Error Handling

## Overview

This laboratory covers how Bash communicates command outcomes through **exit statuses** and how to build resilient, failure-aware automation scripts using defensive shell options (`set -e`, `set -u`, `set -o pipefail`) and explicit control flow (`return`, `exit`, `if`, `&&`, `||`).

Unchecked failures in DevOps and DevSecOps scripts can lead to partial deployments, silent data corruption, or security regressions. Understanding exactly when Bash aborts—and when it does **not**—is critical for reliable production scripting.

## Learning Objectives

By completing this laboratory, you will be able to:

- Inspect and interpret numeric exit statuses (`0` for success, `1–255` for failure) using `$?`.
- Distinguish between `return` (exiting a function) and `exit` (terminating the entire script).
- Propagate function failures explicitly to callers and stop execution safely.
- Enable fail-fast behavior with `set -e` (`errexit`) and understand its key exceptions (`if`, `||`, `&&`).
- Detect unset variables immediately using `set -u` (`nounset`).
- Catch upstream pipeline failures with `set -o pipefail` and handle intentional overrides (`|| true`).
- Combine `set -euo pipefail` deliberately while knowing its boundaries.

## 1. Exit Status Fundamentals (`$?`)

Every executed command returns an integer status code:

| Exit Status | Meaning |
|---|---|
| `0` | Command succeeded |
| `1–255` | Command failed (specific codes vary by tool, e.g. `127` = command not found) |

`$?` holds the exit status of the most recently executed foreground command.

**Experiment:**
- `experiments/01-exit-status-result-control.sh`

## 2. `return` vs. `exit`

A common source of bugs is confusing `return` with `exit`:

| Keyword | Scope | Behavior |
|---|---|---|
| `return [N]` | Inside a function (or sourced script) | Exits **only the current function** and returns status `N` to its caller. The rest of the script continues unless the caller handles the failure. |
| `exit [N]` | Anywhere in a script | Terminates the **entire script process** immediately with exit status `N`. |

```bash
validate_environment() {
    printf 'Validating environment...\n'
    return 1
}

if ! validate_environment; then
    printf 'ERROR: Environment validation failed. Aborting.\n' >&2
    exit 1
fi
```

**Scripts & Experiments:**
- `scripts/exit-vs-return-difference.sh`
- `scripts/error-control.sh`
- `scripts/return-from-exit.sh`
- `experiments/02-return-vs-exit-function-control.sh`
- `experiments/03-exit-vs-return-definitive-comparison.sh`

## 3. Fail-Fast Execution: `set -e` (`errexit`) and Its Exceptions

`set -e` causes Bash to abort immediately when a simple command returns a non-zero exit status.

However, `set -e` intentionally does **not** abort when a failing command is part of a conditional or logical evaluation:

1. **Inside an `if` / `while` / `until` condition:** `if ls /nonexistent; then ... else ... fi` handles the failure without aborting.
2. **Left side of `||` or `&&`:** `ls /nonexistent || printf 'Handled\n'` allows explicit fallback logic.

> [!WARNING]
> Be careful with `cmd1 && cmd2 || cmd3`: if `cmd1` succeeds but `cmd2` fails, `cmd3` will execute. Prefer an explicit `if ... then ... else ... fi` block for clear control flow.

**Scripts & Experiments:**
- `scripts/set-e-abort-on-error.sh`
- `scripts/and-or-logical-chain.sh`
- `experiments/04-set-e-if-condition-behavior.sh`
- `experiments/05-set-e-or-operator-handling.sh`
- `experiments/06-and-or-failure-handling.sh`

## 4. Unbound Variable Protection: `set -u` (`nounset`)

By default, Bash expands undefined variables to an empty string—a dangerous default in destructive commands like `rm -rf "$TARGET_DIR/"`.

Enabling `set -u` causes Bash to emit an `unbound variable` error and terminate immediately when referencing an unset variable:

```bash
set -u
printf 'Environment: %s\n' "$environment" # Fails immediately if unset
```

**Script:**
- `scripts/set-u-unbound-variable.sh`

## 5. Pipeline Error Detection: `set -o pipefail`

By default, a pipeline's exit status is the exit status of its **last command only**. Even with `set -e`, an upstream failure is silently hidden if the downstream command succeeds:

```bash
set -e
ls /directory_that_does_not_exist | cat
# Exit status is 0 (from 'cat') — upstream 'ls' failure was hidden!
```

With `set -o pipefail`, the pipeline returns the exit status of the **rightmost command that failed** (or `0` if all commands succeeded). When a failure in a pipeline is intentionally acceptable, handle it explicitly (e.g., `|| true`):

```bash
set -e
set -o pipefail
ls /directory_that_does_not_exist | grep "root" || true
```

**Scripts & Experiments:**
- `scripts/pipefail-behavior-test.sh`
- `scripts/pipefail-error-suppression-test.sh`
- `experiments/07-pipefail-failure-detection.sh`

## Laboratory Structure

```text
06-exit-status-and-error-handling/
├── README.md
├── scripts/
│   ├── and-or-logical-chain.sh
│   ├── error-control.sh
│   ├── exit-vs-return-difference.sh
│   ├── pipefail-behavior-test.sh
│   ├── pipefail-error-suppression-test.sh
│   ├── return-from-exit.sh
│   ├── set-e-abort-on-error.sh
│   └── set-u-unbound-variable.sh
└── experiments/
    ├── 01-exit-status-result-control.sh
    ├── 02-return-vs-exit-function-control.sh
    ├── 03-exit-vs-return-definitive-comparison.sh
    ├── 04-set-e-if-condition-behavior.sh
    ├── 05-set-e-or-operator-handling.sh
    ├── 06-and-or-failure-handling.sh
    └── 07-pipefail-failure-detection.sh
```

## Validation

Run syntax validation across all scripts and experiments from the repository root:

```bash
for script in modules/01-variables-environment/06-exit-status-and-error-handling/{scripts,experiments}/*.sh; do
    bash -n "$script" && printf 'OK: %s\n' "$script"
done
```

## Best Practices

- Return non-zero codes from helper functions (`return 1`) and let callers or `main` decide whether to abort (`exit 1`).
- Write error messages to `stderr` (`>&2`).
- Use `set -euo pipefail` in production automation scripts, and handle expected non-zero results explicitly with `if` or `||`.
- Never rely on `cmd1 && cmd2 || cmd3` as a drop-in replacement for `if/else`.
- Test both success and failure paths, including missing directories, unset variables, and failing pipeline stages.

## Validation Checklist

- [ ] Exit statuses `0` and non-zero are observed via `$?`.
- [ ] The behavioral difference between `return` and `exit` is demonstrated.
- [ ] `set -e` aborts on unhandled command failure.
- [ ] `set -e` exceptions inside `if`, `&&`, and `||` are verified.
- [ ] `set -u` detects and aborts on unset variable references.
- [ ] Silent pipeline failure without `pipefail` vs. failure detection with `set -o pipefail` is demonstrated.
- [ ] Intentional failure handling with `|| true` under `set -e` and `set -o pipefail` works as expected.
- [ ] All scripts pass `bash -n` syntax validation.
