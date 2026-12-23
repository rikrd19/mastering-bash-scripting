# Laboratory 01: Loops and Iteration

## Overview

This laboratory introduces Bash iteration constructs (`for`, C-style `for ((...))`, `while`, `until`), loop flow control (`break`, `continue`, multi-level `break N`), and safe filesystem traversal (`shopt -s nullglob dotglob` and symlink-aware file type classification).

Reliable iteration is foundational in DevOps automation—from deploying across environment matrices and polling service readiness to auditing filesystems safely when filenames contain spaces, hidden dotfiles, or symbolic links.

## Learning Objectives

By completing this laboratory, you will be able to:

- Iterate safely over arrays, positional script arguments (`"$@"`), numeric ranges, and file globs.
- Choose between `for`, C-style `for ((...))`, `while`, and `until` loops.
- Implement bounded service-readiness polling with `MAX_ATTEMPTS` and explicit failure exit codes.
- Control loop execution with `continue`, `break`, and multi-level `break 2` in nested loops.
- Enable `shopt -s nullglob dotglob` to avoid literal unmatched globs and include hidden files.
- Classify directory entries accurately by testing `-L` (symbolic link) **before** `-f` and `-d`.

## 1. `for` Loops and Iteration Patterns

| Pattern | Syntax | Best Use Case |
|---|---|---|
| Array elements | `for app in "${APPLICATIONS[@]}"; do` | Iterating known collections safely with spaces preserved |
| Script arguments | `for arg in "$@"; do` | Processing arbitrary CLI arguments |
| C-style counter | `for ((i = 0; i < 10; i++)); do` | Explicit numeric counters without spawning external `seq` |
| Brace range | `for attempt in {1..7}; do` | Static integer ranges |
| File glob | `for file in "$DIR"/*; do` | Safe directory traversal (never parse `ls` output) |

**Scripts & Experiments:**
- `scripts/01-basic-for-loop.sh`
- `scripts/02-counted-for-loop.sh`
- `experiments/01-iterate-array.sh`
- `experiments/02-iterate-script-arguments.sh`
- `experiments/03-iterate-numeric-range.sh`
- `experiments/04-iterate-files-glob.sh`

## 2. `while`, `until`, and Service Polling

- **`while`** repeats **while** a condition remains true (ideal for bounded retry/health-check loops).
- **`until`** repeats **until** a condition becomes true (the logical inverse of `while`).

In operational automation, always guard polling loops with a maximum retry count (`MAX_ATTEMPTS`) and fail explicitly (`exit 1`) if readiness is never achieved.

**Scripts:**
- `scripts/03-basic-while-loop.sh`
- `scripts/04-wait-for-service.sh`
- `scripts/05-basic-until-loop.sh`

## 3. Flow Control & Nested Loops

- `continue` skips the remainder of the current iteration.
- `break` exits the innermost enclosing loop.
- `break 2` exits **two** enclosing loop levels at once (useful when aborting an environment × application deployment matrix).

**Scripts:**
- `scripts/06-break-and-continue.sh`
- `scripts/07-nested-loops.sh`
- `scripts/08-break-nested-loops.sh`

## 4. Safe Filesystem Iteration & Symbolic Links

Never iterate over `$(ls)`—filenames with spaces or special characters will break word splitting. Instead, use shell globbing with defensive `shopt` options:

```bash
shopt -s nullglob dotglob

for entry in "$TARGET_DIRECTORY"/*; do
    if [[ -L "$entry" ]]; then
        printf 'Symbolic link: %s\n' "${entry##*/}"
    elif [[ -f "$entry" ]]; then
        printf 'Regular file: %s\n' "${entry##*/}"
    elif [[ -d "$entry" ]]; then
        printf 'Directory: %s\n' "${entry##*/}"
    else
        printf 'Other type: %s\n' "${entry##*/}"
    fi
done
```

> [!IMPORTANT]
> **Why `-L` must come first:** a symbolic link pointing to a regular file also satisfies `[[ -f "$entry" ]]`, and a symlink to a directory also satisfies `[[ -d "$entry" ]]`. Checking `-L` first ensures symlinks are never misclassified.
>
> **Reference (`ln` vs. `ln -s`):** `ln` creates a *hard link* (another directory entry pointing to the same inode), whereas `ln -s` creates a *symbolic link* (a pointer to a target path that becomes dangling if the target is removed).

**Scripts:**
- `scripts/09-file-iteration.sh`
- `scripts/10-file-types-and-symlinks.sh`

## Laboratory Structure

```text
01-loops-and-iteration/
├── README.md
├── scripts/
│   ├── 01-basic-for-loop.sh
│   ├── 02-counted-for-loop.sh
│   ├── 03-basic-while-loop.sh
│   ├── 04-wait-for-service.sh
│   ├── 05-basic-until-loop.sh
│   ├── 06-break-and-continue.sh
│   ├── 07-nested-loops.sh
│   ├── 08-break-nested-loops.sh
│   ├── 09-file-iteration.sh
│   └── 10-file-types-and-symlinks.sh
└── experiments/
    ├── 01-iterate-array.sh
    ├── 02-iterate-script-arguments.sh
    ├── 03-iterate-numeric-range.sh
    └── 04-iterate-files-glob.sh
```

## Validation

Run syntax checks across all scripts and experiments from the repository root:

```bash
for script in modules/02-bash-fundamentals/01-loops-and-iteration/{scripts,experiments}/*.sh; do
    bash -n "$script" && printf 'OK: %s\n' "$script"
done
```

Test the directory inspector on an existing directory and a missing directory:

```bash
./modules/02-bash-fundamentals/01-loops-and-iteration/scripts/10-file-types-and-symlinks.sh modules/02-bash-fundamentals/01-loops-and-iteration
./modules/02-bash-fundamentals/01-loops-and-iteration/scripts/10-file-types-and-symlinks.sh /nonexistent/path
```

## Validation Checklist

- [ ] Array, argument, range, and glob `for` loops execute reliably.
- [ ] `while` and `until` loops terminate predictably with bounded counters.
- [ ] `continue`, `break`, and `break 2` behave as expected in single and nested loops.
- [ ] `shopt -s nullglob dotglob` handles empty directories and hidden files safely.
- [ ] Symbolic links are detected before regular files and directories (`-L` before `-f` and `-d`).
- [ ] All 14 scripts pass `bash -n` syntax validation.
