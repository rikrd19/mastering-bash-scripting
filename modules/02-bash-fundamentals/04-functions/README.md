# Laboratory 04: Functions, Scope, Argument Forwarding, and Composition

## Overview

This laboratory deepens Bash function engineering—covering declaration, positional argument validation, the distinction between **exit status (`return`)** and **data output (`stdout` + `$(...)`)**, variable scoping and shadowing across nested calls, safe argument forwarding (`"$@"` vs. `"$*"`), multi-function composition, and separating standard output from standard error streams.

Modular, well-scoped functions are the backbone of maintainable DevOps and DevSecOps automation.

## Learning Objectives

By completing this laboratory, you will be able to:

- Declare and invoke functions and validate expected argument counts (`$#`).
- Distinguish between returning a **numeric status code** (`return 0`/`return 1`) and emitting a **computed value** on `stdout` for `$(...)` capture.
- Control variable visibility with `local` vs. global mutation, and predict Bash dynamic scoping and variable shadowing across nested function calls.
- Forward arbitrary arguments (including values with spaces) cleanly using `"$@"` instead of `"$*"`.
- Process variable-length argument lists safely in batch operations.
- Compose small single-responsibility functions (`validate` → `prepare` → `deploy`).
- Keep diagnostic errors strictly on `stderr` (`>&2`) while preserving clean `stdout`.

## 1. Declaration, Arguments, and Return Values vs. Exit Status

In Bash, `return` **only** returns a numeric exit status (`0–255`), not strings or objects. To return data from a function, write the value to `stdout` (`printf`) and capture it with command substitution `$(...)`:

```bash
validate_environment() {
    local environment="$1"
    [[ "$environment" == "production" ]]
}

get_deployment_target() {
    local environment="$1"
    printf '/opt/app/%s\n' "$environment"
}

DEPLOYMENT_TARGET=$(get_deployment_target "$ENVIRONMENT")
```

**Scripts:**
- `scripts/01-function-declaration.sh`
- `scripts/02-function-arguments.sh`
- `scripts/03-function-count-argument-validation.sh`
- `scripts/04-function-return-values-vs-exit-status.sh`

## 2. Variable Scope, Dynamic Scoping, and Shadowing

- Variables assigned without `local` inside a function modify or create **global** variables (`06`).
- Variables declared with `local` are isolated from the global scope (`05`), **but visible to callees** down the active call stack due to Bash's dynamic scoping (`07`).
- A callee declaring its own `local` variable with the same name **shadows** the caller's variable without mutating it (`08`).

**Scripts:**
- `scripts/05-function-variable-scope.sh`
- `scripts/06-function-global-variable-modification.sh`
- `scripts/07-function-scope-and-nested-functions.sh`
- `scripts/08-local-variable-shadowing.sh`

## 3. Multi-Argument Handling & Forwarding (`"$@"` vs. `"$*"`)

| Expansion | Behavior with `"payment-api" "staging environment" "2.5.1"` |
|---|---|
| `"$@"` | Preserves **3 separate arguments** (`<staging environment>` stays intact) |
| `"$*"` | Joins all arguments into **1 single string** separated by the first char of `IFS` |

Always use `"$@"` when forwarding arguments to helper functions or iterating over variadic inputs.

**Scripts:**
- `scripts/09-functions-with-multiple-arguments-deployment-functions.sh`
- `scripts/10-argument-forwarding-with-at.sh`
- `scripts/11-arguments-at-vs-star.sh`
- `scripts/12-deployment-multiple-applications.sh`

## 4. Composition & Output Stream Separation

Break complex workflows into focused functions (`validate_deployment` → `prepare_deployment` → `deploy_application`) and send all error messages to `stderr` (`>&2`) so callers capturing `stdout` never mix logs or errors into data values.

**Scripts:**
- `scripts/13-function-composition.sh`
- `scripts/14-separating-stdout-and-stderr-function-output-streams.sh`

## Laboratory Structure

```text
04-functions/
├── README.md
└── scripts/
    ├── 01-function-declaration.sh
    ├── 02-function-arguments.sh
    ├── 03-function-count-argument-validation.sh
    ├── 04-function-return-values-vs-exit-status.sh
    ├── 05-function-variable-scope.sh
    ├── 06-function-global-variable-modification.sh
    ├── 07-function-scope-and-nested-functions.sh
    ├── 08-local-variable-shadowing.sh
    ├── 09-functions-with-multiple-arguments-deployment-functions.sh
    ├── 10-argument-forwarding-with-at.sh
    ├── 11-arguments-at-vs-star.sh
    ├── 12-deployment-multiple-applications.sh
    ├── 13-function-composition.sh
    └── 14-separating-stdout-and-stderr-function-output-streams.sh
```

## Validation

Run syntax validation across all 14 scripts from the repository root:

```bash
for script in modules/02-bash-fundamentals/04-functions/scripts/*.sh; do
    /opt/homebrew/bin/bash -n "$script" && printf 'OK: %s\n' "$script"
done
```

## Validation Checklist

- [ ] Function declarations, argument counts (`$#`), and `return` vs. `stdout` data capture are verified.
- [ ] `local` isolation, global mutation, nested dynamic scoping, and local shadowing are demonstrated.
- [ ] `"$@"` preserves argument boundaries with spaces when forwarding or iterating, unlike `"$*"`.
- [ ] Function composition propagates validation failures cleanly before proceeding.
- [ ] Errors are written to `stderr` (`>&2`) while normal output stays on `stdout`.
- [ ] All 14 scripts pass `bash -n` syntax validation.
