# Laboratory 04: Functions, Scope, Namerefs, Composition, and Libraries

## Overview

This laboratory provides a complete progression in professional Bash function engineering—from basic declarations and variable scope to command substitution with exit-status capture, indexed arrays by value vs. **namerefs (`local -n`)**, multi-stage validation orchestration, and modular reusable function libraries loaded via `source` and `BASH_SOURCE[0]`.

Modular, defensively validated functions are the foundation of maintainable DevOps and DevSecOps automation.

> [!IMPORTANT]
> **Bash Version Requirement:** Namerefs (`local -n`) used in scripts `20`–`23` require **GNU Bash 4.3+** (verified with Homebrew GNU Bash 5.3.20 on macOS).

## Learning Objectives

By completing this laboratory, you will be able to:

- Declare functions, validate argument counts (`$#`), and separate numeric exit statuses (`return`) from `stdout` data captured via `$(...)`.
- Control variable visibility with `local` vs. global mutation, dynamic scoping, and local shadowing.
- Forward arguments cleanly using `"$@"` vs. `"$*"` while preserving internal spaces.
- Capture both `stdout` and non-zero exit statuses safely under `set -e` using `if OUTPUT=$(func "$@"); then ... else STATUS=$?; fi`.
- Distinguish between passing indexed arrays **by value** (`local -a copy=("$@")`) and **by reference** via namerefs (`local -n ref="$array_name"`).
- Check array existence safely (even for empty arrays) with `declare -p "$array_name" &>/dev/null`.
- Compose single-responsibility validators, orchestrators, and deployment executors (`23`).
- Extract shared functions into reusable libraries (`24-function-library.sh`) and source them reliably from any working directory using `BASH_SOURCE[0]`.

## 1. Declaration, Arguments, and Return Values vs. Exit Status

In Bash, `return` **only** returns a numeric exit status (`0–255`). To return computed data, emit it on `stdout` (`printf`) and capture it with `$(...)`:

```bash
if OUTPUT=$(validate_environment "$@"); then
    STATUS=0
    printf 'Captured output: %s\n' "$OUTPUT"
else
    STATUS=$?
    printf 'Validation failed (status %s).\n' "$STATUS"
fi
```

**Scripts:**
- `scripts/01-function-declaration.sh`
- `scripts/02-function-arguments.sh`
- `scripts/03-function-count-argument-validation.sh`
- `scripts/04-function-return-values-vs-exit-status.sh`
- `scripts/15-function-command-substitution.sh`
- `scripts/16-function-output-and-exit-status.sh`
- `scripts/17-defensive-function-argument-validation.sh`

## 2. Variable Scope, Dynamic Scoping, and Shadowing

- Assignments without `local` inside a function mutate or create **global** variables (`06`).
- `local` variables stay isolated from the global scope (`05`) but remain visible to callees down the call chain due to Bash dynamic scoping (`07`).
- Declaring `local` with the same name inside a callee **shadows** the caller's variable without modifying it (`08`).

**Scripts:**
- `scripts/05-function-variable-scope.sh`
- `scripts/06-function-global-variable-modification.sh`
- `scripts/07-function-scope-and-nested-functions.sh`
- `scripts/08-local-variable-shadowing.sh`

## 3. Multi-Argument Handling & Forwarding (`"$@"` vs. `"$*"`)

| Expansion | Behavior with `"payment-api" "staging environment" "2.5.1"` |
|---|---|
| `"$@"` | Preserves **3 separate arguments** (`<staging environment>` stays intact) |
| `"$*"` | Joins all arguments into **1 single string** using the first character of `IFS` |

**Scripts:**
- `scripts/09-functions-with-multiple-arguments-deployment-functions.sh`
- `scripts/10-argument-forwarding-with-at.sh`
- `scripts/11-arguments-at-vs-star.sh`
- `scripts/12-deployment-multiple-applications.sh`

## 4. Indexed Arrays: Value Copy (`local -a`) vs. Reference (`local -n`)

- **By value (`18`, `19`):** `local -a applications=("$@")` builds an isolated local copy; appending inside the function never alters the caller's array.
- **By reference (`20`, `21`):** passing the array's name (`"APPLICATIONS"`) and binding `local -n applications_ref="$array_name"` allows the function to inspect and mutate the caller's array directly.
- **Existence check (`22`):** use `declare -p "$array_name" &>/dev/null` rather than `[[ -v "$array_name" ]]` so declared-but-empty arrays (`APPLICATIONS=()`) are recognized as existing before checking `${#applications_ref[@]} -eq 0`.

**Scripts:**
- `scripts/18-functions-indexed-arrays.sh`
- `scripts/19-function-array-modification.sh`
- `scripts/20-function-array-nameref.sh`
- `scripts/21-function-array-nameref-operation.sh`
- `scripts/22-function-array-validation.sh`

## 5. Composition, Stream Separation, and Reusable Libraries

- Separate validation, orchestration, and execution into single-responsibility functions (`13`, `23`) and write all errors strictly to `stderr` (`>&2`, `14`).
- Extract reusable helpers into a non-executable library file (`24-function-library.sh`, mode `644`) and resolve its path independently of the caller's working directory:

```bash
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/24-function-library.sh"
```

**Scripts:**
- `scripts/13-function-composition.sh`
- `scripts/14-separating-stdout-and-stderr-function-output-streams.sh`
- `scripts/23-function-composition-validation.sh`
- `scripts/24-function-library.sh` *(sourced library, non-executable)*
- `scripts/24-function-library-demo.sh`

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
    ├── 14-separating-stdout-and-stderr-function-output-streams.sh
    ├── 15-function-command-substitution.sh
    ├── 16-function-output-and-exit-status.sh
    ├── 17-defensive-function-argument-validation.sh
    ├── 18-functions-indexed-arrays.sh
    ├── 19-function-array-modification.sh
    ├── 20-function-array-nameref.sh
    ├── 21-function-array-nameref-operation.sh
    ├── 22-function-array-validation.sh
    ├── 23-function-composition-validation.sh
    ├── 24-function-library.sh
    └── 24-function-library-demo.sh
```

## Validation

Run syntax validation across all 25 files from the repository root:

```bash
for script in modules/02-bash-fundamentals/04-functions/scripts/*.sh; do
    /opt/homebrew/bin/bash -n "$script" && printf 'OK: %s\n' "$script"
done
```

Test the reusable library demo across valid, missing-argument, and invalid-environment scenarios:

```bash
./modules/02-bash-fundamentals/04-functions/scripts/24-function-library-demo.sh production
./modules/02-bash-fundamentals/04-functions/scripts/24-function-library-demo.sh
./modules/02-bash-fundamentals/04-functions/scripts/24-function-library-demo.sh testing
```

## Validation Checklist

- [ ] Function declarations, argument counts (`$#`), and `return` vs. `stdout` data capture are verified.
- [ ] `local` isolation, global mutation, nested dynamic scoping, and local shadowing are demonstrated.
- [ ] `"$@"` preserves argument boundaries with spaces when forwarding or iterating, unlike `"$*"`.
- [ ] Combined `stdout` + exit-status capture (`if OUTPUT=$(...); then`) works cleanly under `set -euo pipefail`.
- [ ] Indexed array copy (`local -a`) vs. nameref mutation (`local -n`) and `declare -p` existence checks are validated.
- [ ] Composed validators (`validate_array_not_empty` + `validate_application_names`) gate execution cleanly.
- [ ] `24-function-library-demo.sh` sources `24-function-library.sh` via `BASH_SOURCE[0]` and returns `0`, `1`, and `2` accurately.
- [ ] All 25 files pass `bash -n` syntax validation.
