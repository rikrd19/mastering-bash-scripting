# Laboratory 05: Parameter Expansion

## Overview

This laboratory provides a comprehensive guide to native Bash **parameter expansion**—covering default, assigned, required, and alternate values, string lengths, substring slicing, prefix/suffix trimming, pattern substitution, case modification, and guarded indirect variable expansion (`${!VAR}`).

Native parameter expansion makes DevOps scripts faster, more portable, and resilient under `set -euo pipefail` without spawning external commands (`sed`, `tr`, `cut`, `awk`, `basename`).

> [!IMPORTANT]
> **Bash Version Requirement:** Case modification (`^`, `^^`, `,`, `,,`) and `[[ -v "$VAR" ]]` used in scripts `06`, `07`, `09`, and `10` require **GNU Bash 4.0+** (verified with Homebrew GNU Bash 5.3.20 on macOS).

## Learning Objectives

By completing this laboratory, you will be able to:

- Distinguish exact unset vs. empty-string semantics across `:-`, `-`, `:=`, `:+`, `+`, and `:?`.
- Enforce required positional parameters cleanly using `${1:?ERROR: message}`.
- Measure variable and positional argument lengths safely under `set -u` (`${#VAR}`, `${#1}`).
- Slice strings with positive and negative offsets (`${VAR:offset:length}`, `${VAR: -N}`).
- Trim shortest/longest prefixes (`#`, `##`) and suffixes (`%`, `%%`) for path and filename parsing.
- Perform single and global string substitutions (`${VAR/pat/rep}`, `${VAR//pat/rep}`).
- Transform letter casing globally or selectively by pattern (`^`, `^^`, `,`, `,,`).
- Resolve dynamic configuration variables safely via indirect expansion (`${!VARIABLE_NAME}`) guarded with `[[ -v "$VARIABLE_NAME" ]]`.

## 1. Default, Assigned, Required, and Alternate Expansions

| Syntax | Unset | Set but Empty (`""`) | Set & Non-Empty (`"val"`) | Side Effect |
|---|---|---|---|---|
| `${VAR:-def}` | `def` | `def` | `val` | None |
| `${VAR-def}` | `def` | `""` | `val` | None |
| `${VAR:=def}` | `def` | `def` | `val` | Assigns `def` to `VAR` |
| `${VAR:?err}` | Aborts (`exit 1`, `stderr`) | Aborts (`exit 1`, `stderr`) | `val` | Terminates non-interactive shell |
| `${VAR:+alt}` | `""` | `""` | `alt` | None |
| `${VAR+alt}` | `""` | `alt` | `alt` | None |

**Scripts:**
- `scripts/01-default-values.sh`
- `scripts/11-positional-parameter-expansion.sh`
- `scripts/12-unset-vs-empty-parameter.sh`
- `scripts/13-required-positional-parameters.sh`
- `scripts/14-default-assignment.sh`
- `scripts/15-alternate-values.sh`

## 2. Length, Substrings, and Prefix/Suffix Removal

- **Length (`02`):** `${#VAR}` returns character count; check `[[ "$#" -ge 1 ]]` before `${#1}` under `set -u`.
- **Substrings (`03`):** `${APPLICATION:0:7}` → `payment`; negative offsets require a space after `:` (`${APPLICATION: -3}` → `api`), otherwise `:-` is parsed as the default operator.
- **Prefix/Suffix Removal (`04`):** `#` (shortest prefix), `##` (longest prefix, e.g. basename `${FILE_PATH##*/}`), `%` (shortest suffix), `%%` (longest suffix).

**Scripts:** `02`–`04`

## 3. String Substitution and Case Modification (GNU Bash 4+)

| Operation | Syntax | Example | Result |
|---|---|---|---|
| Replace first match | `${VAR/pat/rep}` | `${APPLICATION/payment/billing}` | `billing-api-payment` |
| Replace all matches | `${VAR//pat/rep}` | `${APPLICATION//payment/billing}` | `billing-api-billing` |
| Uppercase first / all | `${VAR^}` / `${VAR^^}` | `${APPLICATION^^}` | `PAYMENT-API` |
| Lowercase first / all | `${VAR,}` / `${VAR,,}` | `${ENVIRONMENT,,}` | `production` |
| Pattern-filtered case | `${VAR^^p}` / `${VAR,,A}` | `${MIXED_VALUE,,A}` | `PaYMENT-aPI-v2` |

**Scripts:** `05`–`07`

## 4. Indirect Expansion & Dynamic Configuration (`${!VAR}`)

`${!VARIABLE_NAME}` dereferences the variable whose name is stored in `VARIABLE_NAME`. Combining uppercase expansion (`${ENVIRONMENT^^}_URL`) with `[[ -v "$VARIABLE_NAME" ]]` enables dynamic, fail-fast configuration lookups without unsafe `eval`:

```bash
VARIABLE_NAME="${ENVIRONMENT^^}_URL"

if [[ -v "$VARIABLE_NAME" ]]; then
    DEPLOYMENT_URL="${!VARIABLE_NAME}"
    printf 'Deployment URL: %s\n' "$DEPLOYMENT_URL"
else
    printf 'ERROR: Configuration variable does not exist: %s\n' "$VARIABLE_NAME" >&2
    exit 1
fi
```

**Scripts:** `08`–`10`

## Laboratory Structure

```text
05-parameter-expansions/
├── README.md
└── scripts/
    ├── 01-default-values.sh
    ├── 02-string-length.sh
    ├── 03-substring-extraction.sh
    ├── 04-prefix-suffix-removal.sh
    ├── 05-string-substitution.sh
    ├── 06-case-modification.sh
    ├── 07-pattern-case-modification.sh
    ├── 08-indirect-expansion.sh
    ├── 09-dynamic-configuration.sh
    ├── 10-safe-indirect-expansion.sh
    ├── 11-positional-parameter-expansion.sh
    ├── 12-unset-vs-empty-parameter.sh
    ├── 13-required-positional-parameters.sh
    ├── 14-default-assignment.sh
    └── 15-alternate-values.sh
```

## Validation

Run syntax validation across all 15 scripts from the repository root:

```bash
for script in modules/02-bash-fundamentals/05-parameter-expansions/scripts/*.sh; do
    /opt/homebrew/bin/bash -n "$script" && printf 'OK: %s\n' "$script"
done
```

Verify key edge cases (unset vs. empty, required parameters, alternate values):

```bash
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/12-unset-vs-empty-parameter.sh ""
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/13-required-positional-parameters.sh payment-api production
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/13-required-positional-parameters.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/15-alternate-values.sh
```

## Validation Checklist

- [ ] `:-`, `-`, `:=`, `:?`, `:+`, and `+` behaviors are verified across unset, empty, and populated states.
- [ ] `${#VAR}`, `${#1}`, positive/negative slicing, and `#`/`##`/`%`/`%%` trimming work cleanly under `set -euo pipefail`.
- [ ] First vs. global substitution (`/` vs. `//`) and case modification (`^`, `^^`, `,`, `,,`, pattern-filtered) are validated.
- [ ] Indirect expansion `${!VARIABLE_NAME}` is guarded safely with `[[ -v "$VARIABLE_NAME" ]]`.
- [ ] Required positional parameters (`:?`) abort with custom error messages (`exit 1`) when missing.
- [ ] All 15 scripts pass `bash -n` syntax validation.
