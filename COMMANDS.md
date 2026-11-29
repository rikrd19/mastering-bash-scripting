# Command Reference and Execution Log

This document separates commands with observed execution evidence from
reference commands intended for future laboratories.

A command listed under **Validated Execution Records** has supporting
execution evidence in the course development history.

A command listed under **Reference Commands** is an example for future use.
Its presence here does not claim that it has been executed.

## 1. Validated Execution Records

### 1.1 Environment and Interpreter Inspection

Environment checks performed during course development:

```bash
sw_vers
uname -m
git --version
brew --version
brew --prefix
zsh --version
/bin/bash --version | head -n 1
/opt/homebrew/bin/bash --version | head -n 1
```

Interpreter inspection:

```bash
echo "$SHELL"
echo "$BASH_VERSION"
echo "$BASH"

ps -p $$ -o pid=,ppid=,comm=

/opt/homebrew/bin/bash -c '
printf "BASH_VERSION=%s\n" "$BASH_VERSION"
printf "BASH=%s\n" "$BASH"
printf "PID=%s\n" "$$"
printf "PPID=%s\n" "$PPID"
'
```

### 1.2 Module 00 — Environment and Interpreter

System check:

```bash
/opt/homebrew/bin/bash -n modules/00-environment/01-first-script/system-check.sh
/opt/homebrew/bin/bash modules/00-environment/01-first-script/system-check.sh
```

Observed result: syntax validation passed and execution completed with exit
status 0 under GNU Bash 5.3.20.

Bash version compatibility:

```bash
/opt/homebrew/bin/bash modules/00-environment/labs/blindaje.sh
/bin/bash modules/00-environment/labs/blindaje.sh
```

Observed behavior:

- GNU Bash 5.3 continued execution.
- macOS Bash 3.2 exited with status 1.

Defensive execution:

```bash
/opt/homebrew/bin/bash -n modules/00-environment/labs/test_escudo.sh
/opt/homebrew/bin/bash modules/00-environment/labs/test_escudo.sh
```

Observed behavior:

- The first message was displayed.
- The nonexistent command produced a command-not-found error.
- The second message was not displayed.
- The observed exit status was 127.

Interpreter resolution:

```bash
/opt/homebrew/bin/bash -n modules/00-environment/labs/path_resolution_and_interpreter_selection.sh

/opt/homebrew/bin/bash modules/00-environment/labs/path_resolution_and_interpreter_selection.sh
```

Observed behavior:

- When directory A preceded directory B in PATH, `BASH-A` was selected.
- When directory B preceded directory A in PATH, `BASH-B` was selected.
- The temporary test environment was cleaned up on normal exit.

### 1.3 Module 01 — Variables and Environment

Environment inheritance:

```bash
DEPLOY_ENV="production"
printf '%s\n' "$DEPLOY_ENV"

export DEPLOY_ENV="production"
bash -c 'printf "%s\n" "$DEPLOY_ENV"'
```

Source vs. independent execution:

```bash
bash modules/01-variables-environment/01-source-vs-execution/deployment-config.sh

source modules/01-variables-environment/01-source-vs-execution/deployment-config.sh

source modules/01-variables-environment/01-source-vs-execution/deployment-config-export.sh
```

Script argument validation:

```bash
./modules/01-variables-environment/02-script-arguments/deploy.sh production eu-west-1

./modules/01-variables-environment/02-script-arguments/deploy.sh

./modules/01-variables-environment/02-script-arguments/deploy.sh testing eu-west-1

./modules/01-variables-environment/02-script-arguments/deploy.sh production eu-west-1 backup
```

Observed behavior:

- Valid arguments produced exit status 0.
- Missing, invalid, and excessive arguments produced exit status 1.

Subshells and command substitution:

```bash
DEPLOY_ENV="production"

(
    DEPLOY_ENV="staging"
    printf 'Inside subshell: %s\n' "$DEPLOY_ENV"
)

printf 'Parent environment: %s\n' "$DEPLOY_ENV"

CURRENT_DATE="$(date)"
printf 'Current date: %s\n' "$CURRENT_DATE"

RESULT="$(printf 'Hello DevOps')"
printf 'Captured result: %s\n' "$RESULT"
```

Standard output, standard error, and exit status:

```bash
RESULT="$(printf 'Hello DevOps' >&2)"
printf 'Captured value: <%s>\n' "$RESULT"

RESULT="$(false)"
COMMAND_STATUS=$?

printf 'Captured result: %s\n' "$RESULT"
printf 'Command status: %s\n' "$COMMAND_STATUS"
```

Idempotent workspace initialization:

```bash
chmod u+x modules/01-variables-environment/03-idempotent-automation/init-workspace.sh

bash -n modules/01-variables-environment/03-idempotent-automation/init-workspace.sh

./modules/01-variables-environment/03-idempotent-automation/init-workspace.sh /tmp/my-app

find /tmp/my-app -type d

./modules/01-variables-environment/03-idempotent-automation/init-workspace.sh /tmp/my-app

./modules/01-variables-environment/03-idempotent-automation/init-workspace.sh "/tmp/my application"

find "/tmp/my application" -type d

./modules/01-variables-environment/03-idempotent-automation/init-workspace.sh

printf 'Exit status: %s\n' "$?"

./modules/01-variables-environment/03-idempotent-automation/init-workspace.sh /dev/null/my-app

printf 'Exit status: %s\n' "$?"
```

Observed behavior:

- Workspace directories were created.
- Repeated execution was idempotent.
- A directory path containing spaces was handled correctly.
- Missing arguments produced exit status 1.
- An invalid target under `/dev/null` produced an error and exit status 1.
- Partial creation was not automatically rolled back.

## 2. Reference Commands

The following commands are useful during future laboratories. They are
reference examples and are not execution records.

### 2.1 Script Syntax and Permissions

```bash
bash -n path/to/script.sh
chmod u+x path/to/script.sh
```

### 2.2 Script Execution

```bash
bash path/to/script.sh
./path/to/script.sh
```

### 2.3 Filesystem Inspection

```bash
find /path/to/directory -type f
find /path/to/directory -type d
ls -la /path/to/directory
```

### 2.4 Git Inspection

```bash
git status --short
git diff --check
git diff --stat
git diff --name-status
git diff --cached --stat
git branch --show-current
git remote -v
git --no-pager log -5 --oneline
```

## 3. Git Workflow

Use explicit paths when staging changes. Avoid staging the entire repository
without reviewing its contents.

```bash
git status --short

git add path/to/file1 path/to/file2

git diff --cached --check
git diff --cached --stat
git --no-pager diff --cached

git commit -m "type(scope): describe the change"

git status --short
git --no-pager log -1 --format='%h %s'
```

## 4. Documentation Policy

- Keep execution records consistent with observed terminal results.
- Do not describe reference commands as executed tests.
- Record relevant exit statuses and failure behavior.
- Update this document when a laboratory is validated.
- Keep command examples aligned with the official repository structure.
