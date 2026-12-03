# Laboratory 03: Idempotent Automation

## Overview

In DevOps, Site Reliability Engineering (SRE), and infrastructure automation, **idempotency** is a critical engineering requirement:

> An operation is **idempotent** if running it multiple times produces the exact same result as running it once, without causing errors or corrupting existing state.

Automated pipelines, configuration management tools (such as Ansible or Terraform), and continuous deployment jobs frequently re-execute shell scripts. If a script fails on subsequent runs because a directory or resource already exists, the automation is brittle and unsafe.

This laboratory demonstrates how to design safe, idempotent filesystem operations in Bash using defensive constructs like `mkdir -p` and braces expansion.

## Learning Objectives

By completing this laboratory, you will be able to:

- Understand the definition and importance of idempotency in DevOps automation.
- Distinguish between non-idempotent commands (`mkdir`) and idempotent commands (`mkdir -p`).
- Use brace expansion to create multi-tier directory trees atomically.
- Handle positional parameters with defensive validation (`$#` and `set -u`).
- Verify that repeated script executions produce zero side effects on existing files.

## 1. Idempotency vs Non-Idempotency

Consider creating a deployment directory:

### Non-Idempotent (Brittle)

```bash
mkdir /tmp/workspace/logs
```

- **Run 1:** Directory created. Exit status: `0`.
- **Run 2:** Fails with `mkdir: /tmp/workspace/logs: File exists`. Exit status: `1`.
- **Result:** The CI/CD pipeline crashes.

### Idempotent (Defensive & Robust)

```bash
mkdir -p /tmp/workspace/logs
```

- **Run 1:** Directory created. Exit status: `0`.
- **Run 2:** Directory already exists; command succeeds silently. Exit status: `0`.
- **Result:** Pipeline execution continues reliably.

## 2. Shell Brace Expansion

Bash allows generating arbitrary strings using brace expansion:

```bash
mkdir -p "$TARGET_DIR"/{logs,config,backups}
```

This expands into three arguments:
1. `"$TARGET_DIR/logs"`
2. `"$TARGET_DIR/config"`
3. `"$TARGET_DIR/backups"`

Combined with `-p`, any missing parent directories are created automatically in a single atomic command.

## 3. Production Script: `scripts/init-workspace.sh`

The production script [scripts/init-workspace.sh](scripts/init-workspace.sh) initializes an application workspace defensively:

```bash
#!/usr/bin/env bash

set -u

if [[ "$#" -ne 1 ]]; then
    printf 'Usage: %s <target-directory>\n' "$0" >&2
    exit 1
fi

TARGET_DIR="$1"

if mkdir -p "$TARGET_DIR"/{logs,config,backups}; then
    printf 'SUCCESS: Workspace initialized at %s\n' "$TARGET_DIR"
else
    printf 'ERROR: Could not initialize workspace at %s\n' "$TARGET_DIR" >&2
    exit 1
fi
```

### Execution Example

```bash
# First run: creates directories
bash modules/01-variables-environment/03-idempotent-automation/scripts/init-workspace.sh /tmp/my-app

# Second run: succeeds idempotently without error
bash modules/01-variables-environment/03-idempotent-automation/scripts/init-workspace.sh /tmp/my-app
```

## Laboratory Structure

```text
03-idempotent-automation/
├── README.md
├── scripts/
│   └── init-workspace.sh
└── experiments/
    ├── 01-directory-idempotency-check.sh
    └── 02-non-idempotent-mkdir-failure.sh
```

## Validation Checklist

- [ ] Script enforces argument presence (`$# -ne 1`).
- [ ] First execution creates `logs`, `config`, and `backups` directories.
- [ ] Subsequent executions succeed with exit code 0.
- [ ] Existing files inside the target directories are never overwritten or deleted.
