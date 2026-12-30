# Laboratory 05: Parameter Expansion

## Overview

This laboratory covers native Bash **parameter expansion**—manipulating default values, string lengths, substrings, and path prefixes/suffixes directly in the shell without spawning external processes (`sed`, `cut`, `awk`, `basename`).

Native parameter expansion makes DevOps scripts faster, more portable, and safe under `set -euo pipefail`.

## Learning Objectives

By completing this laboratory, you will be able to:

- Provide safe fallback and conditional values using `:-`, `-`, `:=`, and `:+`.
- Measure string and positional parameter lengths safely under `set -u` using `${#VAR}` and `${#1}`.
- Extract substrings with positive and negative offsets (`${VAR:offset:length}` and `${VAR: -N}`).
- Strip shortest and longest prefixes (`#`, `##`) and suffixes (`%`, `%%`) to parse file paths, basenames, and extensions without external commands.

## 1. Default and Alternative Values (`:-`, `-`, `:=`, `:+`)

| Syntax | Behavior when unset | Behavior when empty (`""`) | Mutates variable? |
|---|---|---|---|
| `${VAR:-default}` | Returns `default` | Returns `default` | No |
| `${VAR-default}` | Returns `default` | Preserves `""` | No |
| `${VAR:=default}` | Assigns and returns `default` | Assigns and returns `default` | Yes |
| `${VAR:+alt}` | Returns `""` | Returns `""` (returns `alt` only if non-empty) | No |

**Script:** `scripts/01-default-values.sh`

## 2. String and Positional Parameter Length (`${#VAR}`)

- `${#VAR}` evaluates to the character count of `$VAR` (`0` for empty strings).
- Under `set -u`, always check `[[ "$#" -ge 1 ]]` before accessing `$1` or `${#1}`.

**Script:** `scripts/02-string-length.sh`

## 3. Substring Extraction (`${VAR:offset:length}`)

- Zero-based indexing: `${APPLICATION:0:7}` extracts `payment` from `payment-api`.
- **Negative offsets require a space** (or parentheses) after the colon: `${APPLICATION: -3}` extracts `api` from the end. Without the space, `${APPLICATION:-3}` would be parsed as the `:-` default-value operator!

**Script:** `scripts/03-substring-extraction.sh`

## 4. Prefix and Suffix Removal (`#`, `##`, `%`, `%%`)

| Operator | Direction | Match Mode | Example on `/opt/app/releases/payment-api.tar.gz` |
|---|---|---|---|
| `${VAR#pattern}` | Left (prefix) | Shortest | `${FILE_PATH#*/}` → `opt/app/releases/payment-api.tar.gz` |
| `${VAR##pattern}` | Left (prefix) | Longest | `${FILE_PATH##*/}` → `payment-api.tar.gz` (basename) |
| `${VAR%pattern}` | Right (suffix) | Shortest | `${FILE_NAME%.*}` → `payment-api.tar` |
| `${VAR%%pattern}` | Right (suffix) | Longest | `${FILE_NAME%%.*}` → `payment-api` |

**Script:** `scripts/04-prefix-suffix-removal.sh`

## Laboratory Structure

```text
05-parameter-expansions/
├── README.md
└── scripts/
    ├── 01-default-values.sh
    ├── 02-string-length.sh
    ├── 03-substring-extraction.sh
    └── 04-prefix-suffix-removal.sh
```

## Validation

Run syntax checks and execute all scripts from the repository root:

```bash
for script in modules/02-bash-fundamentals/05-parameter-expansions/scripts/*.sh; do
    /opt/homebrew/bin/bash -n "$script" && printf 'OK: %s\n' "$script"
done

REGION="" DEBUG=1 ./modules/02-bash-fundamentals/05-parameter-expansions/scripts/01-default-values.sh
./modules/02-bash-fundamentals/05-parameter-expansions/scripts/02-string-length.sh devops
./modules/02-bash-fundamentals/05-parameter-expansions/scripts/03-substring-extraction.sh
./modules/02-bash-fundamentals/05-parameter-expansions/scripts/04-prefix-suffix-removal.sh
```

## Validation Checklist

- [ ] `:-`, `-`, `:=`, and `:+` behave accurately for unset, empty, and non-empty variables.
- [ ] `${#VAR}` and `${#1}` execute safely under `set -euo pipefail`.
- [ ] Positive and negative substring offsets (`${VAR: -3}`) extract expected slices.
- [ ] `#`, `##`, `%`, and `%%` remove shortest/longest prefixes and suffixes accurately.
- [ ] All scripts pass `bash -n` syntax validation.
