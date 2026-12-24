# Laboratory 02: Arrays (Indexed, Sparse, and Associative)

## Overview

This laboratory explores Bash data structures: **indexed arrays**, **sparse arrays**, and **associative arrays (key-value maps)**, including creation, mutation, deletion, key-existence vs. empty-value validation (`-v` vs. `-z`), safe word-splitting expansion (`@` vs. `*` and `IFS`), and passing arrays into functions.

Arrays allow DevOps scripts to manage inventories, deployment targets, and structured configuration cleanly without resorting to brittle delimited strings or `eval`.

> [!IMPORTANT]
> **Bash Version Requirement:** Associative arrays (`declare -A`) and `[[ -v "MAP[$key]" ]]` require **GNU Bash 4.3+** (verified with Homebrew GNU Bash 5.3.20 on macOS). They will fail under the legacy macOS `/bin/bash` (3.2.57).

## Learning Objectives

By completing this laboratory, you will be able to:

- Declare, access, and count elements in indexed arrays (`"${ARRAY[@]}"`, `"${#ARRAY[@]}"`).
- Append (`+=`), update (`ARRAY[i]=...`), and remove (`unset 'ARRAY[i]'`) elements safely.
- Understand why `unset` creates **sparse arrays** and iterate safely over existing indexes with `"${!ARRAY[@]}"`.
- Declare and manipulate associative arrays (`declare -A`) for structured key-value configuration.
- Distinguish between **missing keys**, **defined-but-empty keys**, and **configured values** using `[[ -v "MAP[$key]" ]]` and `[[ -z ... ]]`.
- Build reusable configuration validators that verify required keys before deployment.
- Explain how `"${ARRAY[@]}"` vs. `"${ARRAY[*]}"` interacts with `IFS` when elements contain spaces.
- Pass arrays safely to Bash functions and reconstruct them locally with `local -a`.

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
> Associative array key iteration order is **hash-table order (not insertion order)**. Sort keys explicitly if deterministic output order is required.

**Scripts:**
- `scripts/04-associative-arrays.sh`
- `scripts/05-associative-array-iteration.sh`
- `scripts/06-associative-array-operations.sh`

## 4. Key Existence (`-v`) vs. Empty Values (`-z`) and Required-Key Validation

Under `set -u`, referencing an unset associative array key directly (`"${MAP[MISSING]}"`) aborts with an `unbound variable` error. Use the `-v` test operator first to check existence safely:

```bash
if [[ ! -v "DEPLOYMENT_CONFIG[$key]" ]]; then
    printf '%s: MISSING\n' "$key"
elif [[ -z "${DEPLOYMENT_CONFIG[$key]}" ]]; then
    printf '%s: EMPTY\n' "$key"
else
    printf '%s: CONFIGURED (%s)\n' "$key" "${DEPLOYMENT_CONFIG[$key]}"
fi
```

| State | `[[ -v "MAP[$key]" ]]` | `[[ -z "${MAP[$key]}" ]]` |
|---|---|---|
| Missing key | `false` | *(would error under `set -u`)* |
| Defined, empty (`""`) | `true` | `true` |
| Defined, non-empty | `true` | `false` |

**Scripts & Experiment:**
- `scripts/07-check-associative-array-keys.sh`
- `scripts/08-check-key-values.sh`
- `scripts/09-validate-required-keys.sh`
- `experiments/01-associative-array-key-validation-pattern.sh`

## 5. Array Expansion (`@` vs. `*`) and `IFS`

When array elements contain spaces (e.g., `"web server 01"`):

- **`"${SERVERS[@]}"`** expands to **separate quoted arguments**, preserving every element's internal spaces intact.
- **`"${SERVERS[*]}"`** joins all elements into **one single string**, separated by the first character of `$IFS` (by default a space, `$' \t\n'`).

**Script:**
- `scripts/10-array-expansion.sh`

## 6. Passing Arrays to Functions

Pass array elements using `"${APPLICATIONS[@]}"` and rebuild a local array inside the function using `local -a`:

```bash
print_applications() {
    local -a applications=("$@")

    for application in "${applications[@]}"; do
        printf ' - %s\n' "$application"
    done
}

print_applications "${APPLICATIONS[@]}"
```

**Script:**
- `scripts/11-array-functions.sh`

## Laboratory Structure

```text
02-arrays/
├── README.md
├── scripts/
│   ├── 01-indexed-arrays.sh
│   ├── 02-array-operations.sh
│   ├── 03-sparse-arrays.sh
│   ├── 04-associative-arrays.sh
│   ├── 05-associative-array-iteration.sh
│   ├── 06-associative-array-operations.sh
│   ├── 07-check-associative-array-keys.sh
│   ├── 08-check-key-values.sh
│   ├── 09-validate-required-keys.sh
│   ├── 10-array-expansion.sh
│   └── 11-array-functions.sh
└── experiments/
    └── 01-associative-array-key-validation-pattern.sh
```

## Validation

Run syntax checks across all 12 scripts with GNU Bash 5.x from the repository root:

```bash
for script in modules/02-bash-fundamentals/02-arrays/{scripts,experiments}/*.sh; do
    /opt/homebrew/bin/bash -n "$script" && printf 'OK: %s\n' "$script"
done
```

## Validation Checklist

- [ ] Indexed array declaration, element access, and length calculation work as expected.
- [ ] Append (`+=`), update, and quoted `unset` operations behave cleanly under `set -euo pipefail`.
- [ ] Sparse array index gaps are inspected safely with `"${!ARRAY[@]}"`.
- [ ] Associative arrays (`declare -A`) store, iterate, update, and remove key-value entries under GNU Bash 4+.
- [ ] Missing keys, empty keys, and configured values are distinguished safely with `[[ -v ... ]]` and `[[ -z ... ]]`.
- [ ] Required-key validation rejects missing/empty entries cleanly.
- [ ] `"${ARRAY[@]}"` vs. `"${ARRAY[*]}"` and `$IFS` behavior with spaces is verified.
- [ ] Arrays are passed to functions and reconstructed locally with `local -a`.
- [ ] All 12 scripts pass `bash -n` syntax validation.
