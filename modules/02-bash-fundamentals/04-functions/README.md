# Laboratory 04: Functions, Scope, Namerefs, Composition, and Modular Libraries

## Overview

This laboratory provides a complete, production-oriented progression in Bash function engineering—from declarations and variable scope to command substitution with exit-status capture, indexed arrays by value vs. **namerefs (`local -n`)**, multi-stage validation orchestration, and **modular reusable libraries** with execution guards, idempotent include guards, prefixed namespaces, and `BASH_SOURCE[0]` path resolution.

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
- Compose single-responsibility validators, orchestrators, and deployment executors (`13`, `23`).
- Design modular Bash libraries using `BASH_SOURCE[0]` resolution, execution guards (`BASH_SOURCE[0] == $0`), idempotent include guards (`*_LOADED`), and prefixed namespaces (`logging_*`, `validation_*`).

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

**Scripts:** `01`–`04`, `15`–`17`

## 2. Variable Scope, Dynamic Scoping, and Shadowing

- Assignments without `local` inside a function mutate or create **global** variables (`06`).
- `local` variables stay isolated from the global scope (`05`) but remain visible to callees down the call chain due to Bash dynamic scoping (`07`).
- Declaring `local` with the same name inside a callee **shadows** the caller's variable without modifying it (`08`).

**Scripts:** `05`–`08`

## 3. Multi-Argument Handling & Forwarding (`"$@"` vs. `"$*"`)

| Expansion | Behavior with `"payment-api" "staging environment" "2.5.1"` |
|---|---|
| `"$@"` | Preserves **3 separate arguments** (`<staging environment>` stays intact) |
| `"$*"` | Joins all arguments into **1 single string** using the first character of `IFS` |

**Scripts:** `09`–`12`

## 4. Indexed Arrays: Value Copy (`local -a`) vs. Reference (`local -n`)

- **By value (`18`, `19`):** `local -a applications=("$@")` builds an isolated local copy; appending inside the function never alters the caller's array.
- **By reference (`20`, `21`):** passing the array's name (`"APPLICATIONS"`) and binding `local -n applications_ref="$array_name"` allows the function to inspect and mutate the caller's array directly.
- **Existence check (`22`):** use `declare -p "$array_name" &>/dev/null` rather than `[[ -v "$array_name" ]]` so declared-but-empty arrays (`APPLICATIONS=()`) are recognized as existing before checking `${#applications_ref[@]} -eq 0`.

**Scripts:** `18`–`22`

## 5. Composition & Output Stream Separation

- Separate validation, orchestration, and execution into single-responsibility functions (`13`, `23`).
- Write all diagnostic errors strictly to `stderr` (`>&2`, `14`) so callers capturing `stdout` never mix error logs into data output.

**Scripts:** `13`, `14`, `23`

## 6. Modular Bash Library Architecture

Professional multi-file Bash projects rely on four complementary patterns:

| Pattern | Implementation | Purpose |
|---|---|---|
| **Path-safe sourcing** (`24`, `28`) | `SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"` | Source sibling libraries reliably from any working directory |
| **Execution guard** (`25`) | `if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then main "$@"; fi` | Allow a file to be both executed directly and sourced safely without running `main` |
| **Include guard** (`26`, `libraries/*`) | `if [[ -n "${LOGGING_LIBRARY_LOADED:-}" ]]; then return 0; fi` | Ensure idempotent single initialization even when sourced multiple times |
| **Prefixed namespacing** (`27`, `libraries/*`) | `logging_info`, `logging_error`, `validation_check_environment` | Prevent function and variable collisions across loaded libraries |

The capstone script `scripts/28-modular-application.sh` integrates all four patterns by sourcing `scripts/libraries/logging-library.sh` and `scripts/libraries/validation-library.sh` (non-executable `644` library modules) and returning clean CLI exit codes (`0` valid, `1` unsupported environment, `2` missing/extra arguments).

**Scripts & Libraries:** `24`–`28`, `scripts/libraries/logging-library.sh`, `scripts/libraries/validation-library.sh`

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
    ├── 24-function-library-demo.sh
    ├── 25-library-guard-demo.sh
    ├── 26-library-loading-demo.sh
    ├── 26-library-loading-test.sh
    ├── 27-library-a.sh
    ├── 27-library-b.sh
    ├── 27-library-namespace-demo.sh
    ├── 28-modular-application.sh
    └── libraries/
        ├── logging-library.sh
        └── validation-library.sh
```

> [!NOTE]
> Sourced library files (`24-function-library.sh`, `26-library-loading-demo.sh`, `27-library-a.sh`, `27-library-b.sh`, and `libraries/*.sh`) intentionally carry mode `644` (non-executable) because they are designed exclusively to be loaded with `source`.

## Validation

Run syntax validation across all 34 files from the repository root:

```bash
for script in $(find modules/02-bash-fundamentals/04-functions -name "*.sh" | sort); do
    /opt/homebrew/bin/bash -n "$script" && printf 'OK: %s\n' "$script"
done
```

Test the modular library capstone across valid, missing-argument, and invalid-environment paths:

```bash
./modules/02-bash-fundamentals/04-functions/scripts/28-modular-application.sh production
./modules/02-bash-fundamentals/04-functions/scripts/28-modular-application.sh
./modules/02-bash-fundamentals/04-functions/scripts/28-modular-application.sh testing
```

## Validation Checklist

- [ ] Function declarations, argument counts (`$#`), and `return` vs. `stdout` data capture are verified.
- [ ] `local` isolation, global mutation, nested dynamic scoping, and local shadowing are demonstrated.
- [ ] `"$@"` preserves argument boundaries with spaces when forwarding or iterating, unlike `"$*"`.
- [ ] Combined `stdout` + exit-status capture (`if OUTPUT=$(...); then`) works cleanly under `set -euo pipefail`.
- [ ] Indexed array copy (`local -a`) vs. nameref mutation (`local -n`) and `declare -p` existence checks are validated.
- [ ] Composed validators (`validate_array_not_empty` + `validate_application_names`) gate execution cleanly.
- [ ] Execution guard (`BASH_SOURCE[0] == $0`), idempotent include guards (`*_LOADED`), and prefixed namespaces prevent side effects and symbol collisions.
- [ ] `28-modular-application.sh` sources `libraries/logging-library.sh` and `libraries/validation-library.sh` and returns `0`, `1`, and `2` accurately.
- [ ] All 34 files pass `bash -n` syntax validation.
