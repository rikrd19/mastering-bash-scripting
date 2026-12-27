# Laboratory 03: Conditional Statements (`if`, Logical Operators, Regex, and `case`)

## Overview

This laboratory covers decision-making and defensive input validation in Bash using `[[ ... ]]` test expressions, numeric and string comparisons, logical operators (`&&`, `||`, `!`), regular expression matching (`=~`), and `case` pattern matching (single values, multiple aliases, and glob wildcards).

Clear conditional logic is essential in DevOps CLI tools—ensuring invalid environments, malformed semantic versions, or unsafe replica counts are rejected early with explicit error messages and predictable exit statuses.

## Learning Objectives

By completing this laboratory, you will be able to:

- Write clean `if / else` and `if / elif / else` branches using Bash extended tests `[[ ... ]]`.
- Compare integers accurately using `-eq`, `-ne`, `-lt`, `-le`, `-gt`, and `-ge`.
- Combine and negate conditions using `&&` (AND), `||` (OR), and `!` (NOT).
- Inspect strings reliably with `-n` (non-empty), `-z` (empty), `==`, and `!=`.
- Validate structured formats such as semantic versions (`X.Y.Z`) using `[[ "$VAR" =~ regex ]]`.
- Replace verbose `if / elif` chains with readable `case` statements supporting multiple patterns (`|`) and glob wildcards (`*`, `?`, `[0-9]`).
- Build a defensive deployment environment CLI returning distinct exit codes (`0` valid, `1` unsupported value, `2` usage error).

## 1. `if / elif / else` and Numeric Comparisons

Always prefer Bash's `[[ ... ]]` over legacy `[ ... ]`: it avoids unexpected word splitting, supports `&&` / `||` cleanly, and allows pattern and regex matching.

| Operator | Meaning | Example |
|---|---|---|
| `-lt` / `-le` | Less than / Less than or equal | `[[ "$REPLICAS" -lt "$MIN_REPLICAS" ]]` |
| `-gt` / `-ge` | Greater than / Greater than or equal | `[[ "$REPLICAS" -gt "$MAX_REPLICAS" ]]` |
| `-eq` / `-ne` | Equal / Not equal (numeric) | `[[ "$#" -ne 1 ]]` |

**Scripts:**
- `scripts/01-if-else.sh`
- `scripts/02-if-elif-else.sh`
- `scripts/03-numeric-comparisons.sh`

## 2. Logical Operators (`&&`, `||`, `!`)

- `&&`: both conditions must succeed (short-circuits if the first fails).
- `||`: at least one condition must succeed (short-circuits if the first succeeds).
- `!`: negates the result of a condition (`[[ ! "$SERVICE_STATUS" == "running" ]]`).

**Scripts:**
- `scripts/04-logical-and.sh`
- `scripts/05-logical-or.sh`
- `scripts/06-logical-not.sh`

## 3. String Comparisons and Regular Expressions (`=~`)

| Test | Meaning |
|---|---|
| `[[ -n "$VAR" ]]` | String is non-empty |
| `[[ -z "$VAR" ]]` | String is empty |
| `[[ "$A" == "$B" ]]` / `!=` | Exact string equality / inequality (quote right-hand side to prevent glob matching) |
| `[[ "$VER" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]` | Extended Regular Expression (ERE) match |

> [!IMPORTANT]
> **Quoting rule for `=~`:** Leave the regex pattern **unquoted** on the right-hand side of `=~` (or store it in a variable like `pattern='...'` and expand unquoted `[[ "$VERSION" =~ $pattern ]]`). Quoting the regex forces literal string comparison instead of regex evaluation.

**Scripts:**
- `scripts/07-string-comparisons.sh`
- `scripts/08-regex-validation.sh`

## 4. `case` Pattern Matching & Practical CLI

`case` is the idiomatic way to dispatch against discrete values, aliases, or glob patterns:

- **Single values:** `development)`, `staging)`, `production)`, fallback `*)`
- **Multiple patterns (`|`):** `staging|stage|stg)`
- **Wildcards:** `payment-*` (any suffix), `user-???` (3 characters), `service-[0-9]` (single digit)

The capstone script `scripts/12-deployment-environment-cli.sh` integrates argument validation (`return 2` on invalid argument count), `case` alias dispatch (`dev`, `stg`, `prod`), profile selection, and error handling (`return 1` on unsupported environments).

**Scripts:**
- `scripts/09-case-environment.sh`
- `scripts/10-case-multiple-patterns.sh`
- `scripts/11-case-wildcards.sh`
- `scripts/12-deployment-environment-cli.sh`

## Laboratory Structure

```text
03-conditional-statements/
├── README.md
└── scripts/
    ├── 01-if-else.sh
    ├── 02-if-elif-else.sh
    ├── 03-numeric-comparisons.sh
    ├── 04-logical-and.sh
    ├── 05-logical-or.sh
    ├── 06-logical-not.sh
    ├── 07-string-comparisons.sh
    ├── 08-regex-validation.sh
    ├── 09-case-environment.sh
    ├── 10-case-multiple-patterns.sh
    ├── 11-case-wildcards.sh
    └── 12-deployment-environment-cli.sh
```

## Validation

Run syntax checks across all 12 scripts from the repository root:

```bash
for script in modules/02-bash-fundamentals/03-conditional-statements/scripts/*.sh; do
    /opt/homebrew/bin/bash -n "$script" && printf 'OK: %s\n' "$script"
done
```

Test the deployment environment CLI across valid, alias, missing-argument, and invalid-environment paths:

```bash
./modules/02-bash-fundamentals/03-conditional-statements/scripts/12-deployment-environment-cli.sh prod
./modules/02-bash-fundamentals/03-conditional-statements/scripts/12-deployment-environment-cli.sh stg
./modules/02-bash-fundamentals/03-conditional-statements/scripts/12-deployment-environment-cli.sh
./modules/02-bash-fundamentals/03-conditional-statements/scripts/12-deployment-environment-cli.sh testing
```

## Validation Checklist

- [ ] `if / else` and `if / elif / else` branches evaluate accurately with `[[ ... ]]`.
- [ ] Numeric boundary checks (`-lt`, `-gt`, `-ge`) accept valid bounds and reject out-of-range values.
- [ ] Logical operators `&&`, `||`, and `!` enforce combined and negated requirements.
- [ ] String checks (`-n`, `-z`, `==`, `!=`) and semantic-version regex (`=~`) validate input cleanly.
- [ ] `case` statements handle single patterns, `|` aliases, glob wildcards, and `*` fallback errors.
- [ ] `12-deployment-environment-cli.sh` exits `0` on valid environments/aliases, `1` on unsupported environments, and `2` on missing/extra arguments.
- [ ] All 12 scripts pass `bash -n` syntax validation.
