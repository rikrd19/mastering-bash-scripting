# Laboratory 05: Subshells and Command Substitution

## Overview

This laboratory explores how Bash creates isolated execution environments through **subshells** and **command substitution**, how process identifiers and variable scopes behave across execution boundaries, and how to capture output streams and exit statuses reliably.

Understanding subshells, command substitution, standard streams (`stdout`/`stderr`), and exit-status propagation is essential for writing predictable DevOps and DevSecOps automation scripts.

## Learning Objectives

By completing this laboratory, you will be able to:

- Distinguish between subshells `(...)` and command groups `{ ...; }`.
- Verify process isolation using `$$` and `$BASHPID`.
- Explain why variable modifications inside subshells and `$(...)` do not affect the parent shell.
- Capture command output using modern `$(...)` syntax instead of legacy backticks `` `...` ``.
- Nest command substitutions cleanly and safely.
- Predict how Bash strips **trailing newlines** while preserving leading, internal, and trailing spaces.
- Capture and persist exit statuses (`$?`) immediately after execution.
- Evaluate command success directly with `if` and handle multi-code results using `case`.
- Separate `stdout` from `stderr` and combine streams intentionally with `2>&1` and `tee`.

## 1. Subshells vs. Command Groups

Bash offers two ways to group commands, with very different isolation guarantees:

| Construct | Execution Context | `$BASHPID` | Variable Changes Persist in Parent? |
|---|---|---|---|
| `{ cmd1; cmd2; }` | Current shell (command group) | Same as parent | Yes |
| `( cmd1; cmd2 )` | Child subshell | New PID | No (isolated) |

> [!NOTE]
> `$$` always reports the PID of the main parent shell, even inside a subshell. Use `$BASHPID` (Bash 4+) to observe the actual PID of the subshell process.

**Scripts:**
- `scripts/subshell-pid-verification.sh`
- `scripts/grouping-vs-subshell-pid.sh`
- `scripts/variable-scope-group-vs-subshell.sh`

## 2. Command Substitution: `$(...)` vs. Backticks

Command substitution runs a command inside a subshell and replaces the expression with its captured standard output (`stdout`):

```bash
execution_date=$(date)
```

### Modern `$(...)` vs. Legacy Backticks

Prefer `$(...)` over backticks (`` `...` ``):
- Nesting is natural and readable: `result=$(printf '%s\n' "$(whoami) $(hostname) $(date)")`.
- Quoting rules inside `$(...)` are independent and far less error-prone.
- Backticks require complex backslash escaping when nested and are deprecated in modern Bash style guides.

**Script:**
- `scripts/nesting-with-backticks.sh`

## 3. Trailing Newlines and Whitespace Handling

A key rule of Bash command substitution:

- **All trailing newline characters (`\n`) are stripped** from the captured output.
- **Internal newlines**, **leading spaces**, and **trailing spaces** are **preserved** (as long as the variable expansion is properly double-quoted: `"$result"`).

```bash
result=$(printf '  deployment completed   \n\n')
printf 'Captured value: >%s<\n' "$result"
# Output: Captured value: >  deployment completed   <
```

**Scripts:**
- `scripts/command-substitution-newlines.sh`
- `scripts/command-substitution-whitespace.sh`

## 4. Exit Status Persistence and Command Evaluation

Every command returns a numeric exit status (`0` for success, `1–255` for failure), stored in `$?`.

### Persisting `$?` immediately

`$?` is overwritten by **every** subsequent command (including `printf` or `echo`). When capturing both output and status from `$(...)`, persist `$?` into a variable immediately:

```bash
result="$(command_that_may_fail)"
status="$?"

if [[ "$status" -eq 0 ]]; then
    printf 'SUCCESS: %s\n' "$result"
else
    printf 'ERROR: Command failed with status %s\n' "$status" >&2
fi
```

### Direct evaluation with `if` and `case`

- Use `if command; then ...` when you only care about success (`0`) vs. failure (non-zero).
- Use `case "$?"` (or `case "$status"`) when different exit codes carry distinct meanings (for example, `grep` returns `0` for match, `1` for no match, and `2` for execution error).

**Scripts:**
- `scripts/validate-grep-exit-status.sh`
- `scripts/direct-command-evaluation.sh`
- `scripts/check-user.sh`

## 5. `stdout`, `stderr`, and `2>&1` Redirection

Command substitution `$(...)` captures **standard output (FD 1)** only. Messages sent to **standard error (FD 2)** pass directly to the terminal unless redirected:

```bash
# Captures both stdout and stderr by redirecting FD 2 to FD 1
result=$(grep "root" /nonexistent/file 2>&1)
```

For operational logging, process substitution combined with `tee` and `2>&1` allows mirroring both streams simultaneously to the console and a log file:

```bash
exec > >(tee -a "$LOG_FILE") 2>&1
```

## Laboratory Structure

```text
05-subshell-and-command-substitution/
├── README.md
├── scripts/
│   ├── check-user.sh
│   ├── command-substitution-newlines.sh
│   ├── command-substitution-whitespace.sh
│   ├── direct-command-evaluation.sh
│   ├── grouping-vs-subshell-pid.sh
│   ├── nesting-with-backticks.sh
│   ├── subshell-pid-verification.sh
│   ├── validate-grep-exit-status.sh
│   └── variable-scope-group-vs-subshell.sh
└── experiments/
    ├── 01-process-isolation-subshell.sh
    ├── 02-command-substitution-basics.sh
    ├── 03-substitution-environment-isolation.sh
    ├── 04-subshell-variable-persistence.sh
    ├── 05-subshell-verification-lab.sh
    ├── 06-command-substitution-exit-status.sh
    ├── 07-subshell-exit-status-propagation.sh
    ├── 08-stderr-stream-isolation.sh
    ├── 09-process-insolation-practice.sh
    ├── 10-command-substitution-practice.sh
    ├── 11-command-substitution-isolation.sh
    ├── 12-stdout-stderror-capture.sh
    ├── 13-command-substitution-status-branching.sh
    └── 14-stdout-stderr-log-redirection.sh
```

## Validation

Run syntax checks across all scripts and experiments from the repository root:

```bash
for script in modules/01-variables-environment/05-subshell-and-command-substitution/{scripts,experiments}/*.sh; do
    bash -n "$script" && printf 'OK: %s\n' "$script"
done
```

## Best Practices

- Prefer `$(...)` over legacy backticks `` `...` `` for readability and safe nesting.
- Always quote variable expansions (`"$result"`) to preserve whitespace and prevent word splitting.
- Use `$BASHPID` instead of `$$` when verifying subshell execution.
- Save `$?` into a named variable immediately if any command runs before checking it.
- Prefer direct `if command; then` evaluation over checking `if [[ $? -eq 0 ]]` when only pass/fail matters.
- Redirect `stderr` explicitly (`2>&1`) only when you intentionally want error messages captured alongside `stdout`.

## Validation Checklist

- [ ] Subshell isolation vs. command group execution is verified using `$BASHPID`.
- [ ] Variable changes inside `(...)` and `$(...)` do not leak to the parent shell.
- [ ] Modern `$(...)` nesting works cleanly without backtick escaping.
- [ ] Trailing newline stripping and whitespace preservation are verified.
- [ ] Exit statuses are persisted immediately without being overwritten by intermediate commands.
- [ ] `if` direct evaluation and `case` multi-code branching (`0`, `1`, `2`) are validated.
- [ ] `stdout` vs. `stderr` separation and `2>&1` redirection behavior are demonstrated.
- [ ] All scripts pass `bash -n` syntax validation.
