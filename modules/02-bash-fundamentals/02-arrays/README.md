# Laboratory 02: Arrays (Indexed, Sparse, and Associative)

## Overview

This laboratory explores Bash data structures: **indexed arrays**, **sparse arrays**, and **associative arrays (key-value maps)**, including safe creation, appending, mutation, deletion, length inspection, and key/index iteration.

Arrays allow DevOps scripts to manage inventories, deployment targets, and structured configuration cleanly without resorting to brittle delimited strings or `eval`.

> [!IMPORTANT]
> **Bash Version Requirement:** Associative arrays (`declare -A`) require **GNU Bash 4.0+**. On macOS, ensure scripts run with Homebrew GNU Bash (`/opt/homebrew/bin/bash`, verified 5.3.20) rather than the legacy system `/bin/bash` (3.2.57).

## Learning Objectives

By completing this laboratory, you will be able to:

- Declare, access, and count elements in indexed arrays (`"${ARRAY[@]}"`, `"${#ARRAY[@]}"`).
- Append (`+=`), update (`ARRAY[i]=...`), and remove (`unset 'ARRAY[i]'`) elements safely.
- Understand why `unset` creates **sparse arrays** with non-contiguous indexes.
- Iterate safely over sparse array indexes using `"${!ARRAY[@]}"` and understand `"${!ARRAY[*]}"`.
- Declare and manipulate associative arrays (`declare -A`) for structured key-value configuration.
- Iterate over associative array keys safely using `"${!MAP[@]}"`.

## 1. Indexed Arrays & Operations

Indexed arrays are zero-based (`0`, `1`, `2`, ...):

```bash
APPLICATIONS=("payment-api" "user-service" "notification-service")

APPLICATIONS+=("inventory-service")       # Append
APPLICATIONS[1]="authentication-service"  # Modify
unset 'APPLICATIONS[2]'                   # Delete by index (quoted to avoid globbing)
```

| Expression | Meaning |
|---|---|
| `"${APPLICATIONS[0]}"` | Value at index `0` |
| `"${APPLICATIONS[@]}"` | All values as separate quoted words |
| `"${#APPLICATIONS[@]}"` | Total number of existing elements |
| `"${!APPLICATIONS[@]}"` | All existing indexes/keys as separate words |

**Scripts:**
- `scripts/01-indexed-arrays.sh`
- `scripts/02-array-operations.sh`

## 2. Sparse Arrays

Deleting an element with `unset 'APPLICATIONS[1]'` does **not** re-index subsequent elements—it leaves a gap (e.g., indexes `0`, `2`, `3`).

Always iterate by existing indexes (`"${!APPLICATIONS[@]}"`) instead of assuming contiguous `0..N-1` numbering (which would trigger an `unbound variable` error under `set -u`):

```bash
for index in "${!APPLICATIONS[@]}"; do
    printf 'Index: %s | Application: %s\n' "$index" "${APPLICATIONS[$index]}"
done
```

**Script:**
- `scripts/03-sparse-arrays.sh`

## 3. Associative Arrays (`declare -A`)

Associative arrays store string key-value pairs and must be declared explicitly with `declare -A`:

```bash
declare -A DEPLOYMENT_CONFIG

DEPLOYMENT_CONFIG[APPLICATION]="payment-api"
DEPLOYMENT_CONFIG[ENVIRONMENT]="production"
DEPLOYMENT_CONFIG[REPLICAS]="3"

for key in "${!DEPLOYMENT_CONFIG[@]}"; do
    printf '%s: %s\n' "$key" "${DEPLOYMENT_CONFIG[$key]}"
done

unset 'DEPLOYMENT_CONFIG[REGION]'
```

> [!NOTE]
> Associative array key iteration order is **hash-table order (not insertion order)**. Never assume keys will print in the order they were added; sort keys explicitly if deterministic output order is required.

**Scripts:**
- `scripts/04-associative-arrays.sh`
- `scripts/05-associative-array-iteration.sh`
- `scripts/06-associative-array-operations.sh`

## Laboratory Structure

```text
02-arrays/
├── README.md
└── scripts/
    ├── 01-indexed-arrays.sh
    ├── 02-array-operations.sh
    ├── 03-sparse-arrays.sh
    ├── 04-associative-arrays.sh
    ├── 05-associative-array-iteration.sh
    └── 06-associative-array-operations.sh
```

## Validation

Run syntax checks and execute all 6 scripts with GNU Bash 5.x from the repository root:

```bash
for script in modules/02-bash-fundamentals/02-arrays/scripts/*.sh; do
    /opt/homebrew/bin/bash -n "$script" && printf 'OK: %s\n' "$script"
done

/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/01-indexed-arrays.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/02-array-operations.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/03-sparse-arrays.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/04-associative-arrays.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/05-associative-array-iteration.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/06-associative-array-operations.sh
```

## Validation Checklist

- [ ] Indexed array declaration, element access, and length calculation work as expected.
- [ ] Append (`+=`), update, and quoted `unset` operations behave cleanly under `set -euo pipefail`.
- [ ] Sparse array index gaps are inspected safely with `"${!ARRAY[@]}"`.
- [ ] Associative arrays (`declare -A`) store, iterate, update, and remove key-value entries under GNU Bash 4+.
- [ ] All 6 scripts pass `bash -n` syntax validation.
