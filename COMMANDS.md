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
/opt/homebrew/bin/bash modules/00-environment/labs/version-guard.sh
/bin/bash modules/00-environment/labs/version-guard.sh
```

Observed behavior:

- GNU Bash 5.3 continued execution.
- macOS Bash 3.2 exited with status 1.

Defensive execution:

```bash
/opt/homebrew/bin/bash -n modules/00-environment/labs/strict-mode-guard-test.sh
/opt/homebrew/bin/bash modules/00-environment/labs/strict-mode-guard-test.sh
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
bash modules/01-variables-environment/01-source-vs-execution/scripts/deployment-config.sh

source modules/01-variables-environment/01-source-vs-execution/scripts/deployment-config.sh

source modules/01-variables-environment/01-source-vs-execution/scripts/deployment-config-export.sh
```

Script argument validation:

```bash
./modules/01-variables-environment/02-script-arguments/scripts/deploy.sh production eu-west-1

./modules/01-variables-environment/02-script-arguments/scripts/deploy.sh

./modules/01-variables-environment/02-script-arguments/scripts/deploy.sh testing eu-west-1

./modules/01-variables-environment/02-script-arguments/scripts/deploy.sh production eu-west-1 backup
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
chmod u+x modules/01-variables-environment/03-idempotent-automation/scripts/init-workspace.sh

bash -n modules/01-variables-environment/03-idempotent-automation/scripts/init-workspace.sh

./modules/01-variables-environment/03-idempotent-automation/scripts/init-workspace.sh /tmp/my-app

find /tmp/my-app -type d

./modules/01-variables-environment/03-idempotent-automation/scripts/init-workspace.sh /tmp/my-app

./modules/01-variables-environment/03-idempotent-automation/scripts/init-workspace.sh "/tmp/my application"

find "/tmp/my application" -type d

./modules/01-variables-environment/03-idempotent-automation/scripts/init-workspace.sh

printf 'Exit status: %s\n' "$?"

./modules/01-variables-environment/03-idempotent-automation/scripts/init-workspace.sh /dev/null/my-app

printf 'Exit status: %s\n' "$?"
```

Observed behavior:

- Workspace directories were created.
- Repeated execution was idempotent.
- A directory path containing spaces was handled correctly.
- Missing arguments produced exit status 1.
- An invalid target under `/dev/null` produced an error and exit status 1.
- Partial creation was not automatically rolled back.

Exit status and defensive error handling (Laboratory 06):

```bash
for script in modules/01-variables-environment/06-exit-status-and-error-handling/{scripts,experiments}/*.sh; do
    bash -n "$script"
done

bash modules/01-variables-environment/06-exit-status-and-error-handling/experiments/01-exit-status-result-control.sh
bash modules/01-variables-environment/06-exit-status-and-error-handling/experiments/02-return-vs-exit-function-control.sh
bash modules/01-variables-environment/06-exit-status-and-error-handling/experiments/03-exit-vs-return-definitive-comparison.sh
bash modules/01-variables-environment/06-exit-status-and-error-handling/scripts/set-e-abort-on-error.sh
bash modules/01-variables-environment/06-exit-status-and-error-handling/scripts/set-u-unbound-variable.sh
bash modules/01-variables-environment/06-exit-status-and-error-handling/scripts/pipefail-behavior-test.sh
bash modules/01-variables-environment/06-exit-status-and-error-handling/experiments/07-pipefail-failure-detection.sh
bash modules/01-variables-environment/06-exit-status-and-error-handling/scripts/pipefail-error-suppression-test.sh
```

Observed behavior:

- All 15 scripts and experiments passed `bash -n` syntax validation.
- `01-exit-status-result-control.sh` reported exit statuses `0` and `1` via `$?`.
- `02-return-vs-exit-function-control.sh` terminated the script with exit status `1` after catching a function failure.
- `03-exit-vs-return-definitive-comparison.sh` showed that `return 1` exited `main` while allowing subsequent top-level commands to inspect `$?` (`1`) and continue (script exit `0`).
- `set-e-abort-on-error.sh` aborted on the missing directory with exit status `1` before reaching Step 2.
- `set-u-unbound-variable.sh` aborted with `environment: unbound variable` and exit status `1`.
- `pipefail-behavior-test.sh` (without `pipefail`) hid the upstream `ls` failure because `cat` succeeded (exit status `0`).
- `07-pipefail-failure-detection.sh` (with `set -e` and `set -o pipefail`) caught the upstream pipeline failure and aborted with exit status `1`.
- `pipefail-error-suppression-test.sh` explicitly suppressed the expected pipeline failure via `|| true` and completed with exit status `0`.

Traps, signal handling, and cleanup (Laboratory 07):

```bash
for script in modules/01-variables-environment/07-trap-and-cleanup/scripts/*.sh; do
    bash -n "$script"
done

bash modules/01-variables-environment/07-trap-and-cleanup/scripts/01-trap-exit-cleanup.sh
bash modules/01-variables-environment/07-trap-and-cleanup/scripts/02-trap-temp-file-cleanup.sh
bash modules/01-variables-environment/07-trap-and-cleanup/scripts/05-trap-err-error-reporting.sh
bash modules/01-variables-environment/07-trap-and-cleanup/scripts/06-trap-err-and-exit-cleanup.sh
bash modules/01-variables-environment/07-trap-and-cleanup/scripts/07-return-vs-exit-error-handling.sh
bash modules/01-variables-environment/07-trap-and-cleanup/scripts/08-function-error-propagation.sh
bash modules/01-variables-environment/07-trap-and-cleanup/scripts/10-integrated-deployment-validate-cli.sh invalid
bash modules/01-variables-environment/07-trap-and-cleanup/scripts/10-integrated-deployment-validate-cli.sh success
bash modules/01-variables-environment/07-trap-and-cleanup/scripts/10-integrated-deployment-validate-cli.sh failure
```

Observed behavior:

- All 10 scripts passed `bash -n` syntax validation.
- `01-trap-exit-cleanup.sh` and `02-trap-temp-file-cleanup.sh` executed `cleanup` on `EXIT`, removing the `mktemp` file and exiting with status `0`.
- `05-trap-err-error-reporting.sh` reported exit code `1`, line number `24`, and failed command `false`, exiting with status `1`.
- `06-trap-err-and-exit-cleanup.sh` triggered `ERR` reporting (line `37`, `false`) followed by `EXIT` cleanup removing the temporary file, exiting with status `1`.
- `07-return-vs-exit-error-handling.sh` handled the function failure inside `if` and continued execution (exit `0`).
- `08-function-error-propagation.sh` propagated the failure across `validate_configuration` → `prepare_deployment` → `main`, aborting with exit status `1`.
- `10-integrated-deployment-validate-cli.sh`:
  - Invalid or missing arguments exited immediately with status `2` without allocating temporary resources or firing cleanup/error handlers.
  - `success` completed all 3 steps, executed `EXIT` cleanup, and exited with status `0`.
  - `failure` fired `ERR` reporting (line `108`, `false`), executed `EXIT` cleanup removing the temporary file, and exited with status `1`.

### 1.4 Module 02 — Bash Fundamentals

Loops and iteration (Laboratory 01):

```bash
for script in modules/02-bash-fundamentals/01-loops-and-iteration/{scripts,experiments}/*.sh; do
    /opt/homebrew/bin/bash -n "$script"
done

/opt/homebrew/bin/bash modules/02-bash-fundamentals/01-loops-and-iteration/experiments/01-iterate-array.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/01-loops-and-iteration/experiments/02-iterate-script-arguments.sh payment-api user-service
/opt/homebrew/bin/bash modules/02-bash-fundamentals/01-loops-and-iteration/experiments/03-iterate-numeric-range.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/01-loops-and-iteration/scripts/01-basic-for-loop.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/01-loops-and-iteration/scripts/02-counted-for-loop.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/01-loops-and-iteration/scripts/03-basic-while-loop.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/01-loops-and-iteration/scripts/06-break-and-continue.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/01-loops-and-iteration/scripts/07-nested-loops.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/01-loops-and-iteration/scripts/08-break-nested-loops.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/01-loops-and-iteration/scripts/09-file-iteration.sh modules/02-bash-fundamentals/02-arrays/scripts
/opt/homebrew/bin/bash modules/02-bash-fundamentals/01-loops-and-iteration/scripts/10-file-types-and-symlinks.sh modules/02-bash-fundamentals/01-loops-and-iteration
```

Observed behavior:

- All 14 scripts and experiments passed `bash -n` syntax validation under GNU Bash 5.3.20.
- `01-basic-for-loop.sh`, `02-counted-for-loop.sh`, and `03-basic-while-loop.sh` completed all iterations with exit status `0`.
- `06-break-and-continue.sh` skipped attempt `3` and terminated at attempt `6` (exit `0`).
- `07-nested-loops.sh` printed the full 3×2 environment/application matrix; `08-break-nested-loops.sh` exited both loops immediately on `user-service` via `break 2`.
- `09-file-iteration.sh` listed only regular files using `shopt -s nullglob dotglob`; `10-file-types-and-symlinks.sh` classified directory entries cleanly (checking `-L` before `-f` and `-d`).

Arrays — indexed, sparse, and associative (Laboratory 02):

```bash
for script in modules/02-bash-fundamentals/02-arrays/{scripts,experiments}/*.sh; do
    /opt/homebrew/bin/bash -n "$script"
done

/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/01-indexed-arrays.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/02-array-operations.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/03-sparse-arrays.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/04-associative-arrays.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/05-associative-array-iteration.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/06-associative-array-operations.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/07-check-associative-array-keys.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/08-check-key-values.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/09-validate-required-keys.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/10-array-expansion.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/11-array-functions.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/12-array-functions-with-arguments.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/13-associative-array-functions.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/14-modify-associative-array-function.sh
printf '2\n' | /opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/15-deployment-configuration-manager.sh
printf '9\n' | /opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/scripts/15-deployment-configuration-manager.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/02-arrays/experiments/01-associative-array-key-validation-pattern.sh
```

Observed behavior:

- All 16 scripts passed `bash -n` syntax validation under GNU Bash 5.3.20.
- `01-indexed-arrays.sh` and `02-array-operations.sh` validated indexing, append (`+=`), update, and multi-index `unset` (final count `1`).
- `03-sparse-arrays.sh` confirmed `unset 'APPLICATIONS[1]'` preserved remaining indexes `0 2 3` without re-indexing (`"${!APPLICATIONS[@]}"` and `"${!APPLICATIONS[*]}"`).
- `04-associative-arrays.sh`, `05-associative-array-iteration.sh`, and `06-associative-array-operations.sh` validated `declare -A` creation, key iteration, entry updates, additions (`REPLICAS`), and key deletion (`REGION`).
- `07-check-associative-array-keys.sh`, `08-check-key-values.sh`, and `09-validate-required-keys.sh` validated key existence (`-v`), empty-value detection (`-z`), and full required-key validation (`exit 0`).
- `01-associative-array-key-validation-pattern.sh` detected the missing `REGION` key and empty `MAINTENANCE_WINDOW`, exiting with status `1`.
- `10-array-expansion.sh` confirmed `"${SERVERS[@]}"` preserved 3 elements with internal spaces whereas `"${SERVERS[*]}"` joined them into 1 string using `$IFS` (`$' \t\n'`).
- `11-array-functions.sh` and `12-array-functions-with-arguments.sh` passed indexed arrays (and leading scalar args via `shift`) cleanly into functions using `local -a` (`exit 0`).
- `13-associative-array-functions.sh` and `14-modify-associative-array-function.sh` read and mutated caller associative arrays via namerefs (`local -n`, updating `ENVIRONMENT` to `production` and `VERSION` to `3.0.0`, `exit 0`).
- `15-deployment-configuration-manager.sh` selected `user-service` and passed validation on input `2` (`exit 0`), and rejected out-of-range input `9` with an error on `stderr` (`exit 1`).

Conditional statements, regex validation, and `case` dispatch (Laboratory 03):

```bash
for script in modules/02-bash-fundamentals/03-conditional-statements/scripts/*.sh; do
    /opt/homebrew/bin/bash -n "$script"
done

/opt/homebrew/bin/bash modules/02-bash-fundamentals/03-conditional-statements/scripts/01-if-else.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/03-conditional-statements/scripts/02-if-elif-else.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/03-conditional-statements/scripts/03-numeric-comparisons.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/03-conditional-statements/scripts/04-logical-and.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/03-conditional-statements/scripts/05-logical-or.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/03-conditional-statements/scripts/06-logical-not.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/03-conditional-statements/scripts/07-string-comparisons.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/03-conditional-statements/scripts/08-regex-validation.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/03-conditional-statements/scripts/09-case-environment.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/03-conditional-statements/scripts/10-case-multiple-patterns.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/03-conditional-statements/scripts/11-case-wildcards.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/03-conditional-statements/scripts/12-deployment-environment-cli.sh prod
/opt/homebrew/bin/bash modules/02-bash-fundamentals/03-conditional-statements/scripts/12-deployment-environment-cli.sh stg
/opt/homebrew/bin/bash modules/02-bash-fundamentals/03-conditional-statements/scripts/12-deployment-environment-cli.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/03-conditional-statements/scripts/12-deployment-environment-cli.sh testing
```

Observed behavior:

- All 12 scripts passed `bash -n` syntax validation under GNU Bash 5.3.20.
- `01`–`03` validated `if/else`, `if/elif/else`, and numeric range bounds (`3` within `[2, 5]`, `exit 0`).
- `04`–`06` validated `&&` (rejected `REPLICAS=1` under `production`, `exit 1`), `||` (authorized `eu-west-1`, `exit 0`), and `!` (`exit 0`).
- `07`–`08` validated string tests (`-n`, `-z`, `==`, `!=`) and semantic-version ERE regex `^[0-9]+\.[0-9]+\.[0-9]+$` (`2.5.1`, `exit 0`).
- `09`–`11` validated single-pattern `case` (`exit 0`), multi-pattern alias fallback on `testing` (`exit 1`), and wildcard glob matching (`exit 0`).
- `12-deployment-environment-cli.sh` exited `0` for `prod` and `stg`, `2` when invoked with missing arguments, and `1` for unsupported environment `testing`.

Functions, scope, namerefs, composition, and modular libraries (Laboratory 04):

```bash
for script in $(find modules/02-bash-fundamentals/04-functions -name "*.sh" | sort); do
    /opt/homebrew/bin/bash -n "$script"
done

/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/15-function-command-substitution.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/16-function-output-and-exit-status.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/17-defensive-function-argument-validation.sh production
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/17-defensive-function-argument-validation.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/17-defensive-function-argument-validation.sh staging
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/18-functions-indexed-arrays.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/19-function-array-modification.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/20-function-array-nameref.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/21-function-array-nameref-operation.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/22-function-array-validation.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/23-function-composition-validation.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/24-function-library-demo.sh production
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/24-function-library-demo.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/24-function-library-demo.sh testing
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/25-library-guard-demo.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/26-library-loading-test.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/27-library-namespace-demo.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/28-modular-application.sh production
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/28-modular-application.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/04-functions/scripts/28-modular-application.sh testing
```

Observed behavior:

- All 34 files in `04-functions/` passed `bash -n` syntax validation under GNU Bash 5.3.20.
- `01`–`04` validated function declarations, positional argument count checks (`$#`), and returning exit status (`return 0`/`1`) vs. capturing `stdout` values (`/opt/app/production`).
- `05`–`08` validated `local` isolation, global mutation, nested dynamic scoping (`staging`), and local variable shadowing (`testing` inside callee without altering `staging` or `development`).
- `09`–`12` validated multi-argument validation, `"$@"` forwarding preserving `<staging environment>`, `"$@"` vs. `"$*"` expansion, and variadic batch deployment (`3` applications).
- `13`–`14` validated multi-function composition (`validate_deployment` → `prepare_deployment` → `deploy_application`) and `stdout`/`stderr` stream separation with nounset-safe `${1:-}`.
- `15`–`17` validated `$(...)` path generation, combined `if OUTPUT=$(...); then` status capture, and defensive argument validation reporting function exit statuses `0` (`production`), `2` (missing arg), and `1` (`staging`).
- `18`–`21` contrasted local array copy (`local -a`, original count remained `2`) against nameref mutation (`local -n`, caller array grew from `2` to `3`).
- `22`–`23` validated `declare -p` array existence checks, empty-element checks, regex naming validation, and composed validation-orchestration (`exit 0`).
- `24-function-library-demo.sh` sourced `24-function-library.sh` via `BASH_SOURCE[0]` and exited `0` (`production`), `2` (missing arg), and `1` (`testing`).
- `25-library-guard-demo.sh` verified the `BASH_SOURCE[0] == $0` execution guard (`exit 0`).
- `26-library-loading-test.sh` sourced `26-library-loading-demo.sh` three times and initialized the library only once via `LIBRARY_LOADED` (`exit 0`).
- `27-library-namespace-demo.sh` loaded `27-library-a.sh` (`1.0.0`) and `27-library-b.sh` (`2.0.0`) without symbol collisions (`exit 0`).
- `28-modular-application.sh` sourced `libraries/logging-library.sh` and `libraries/validation-library.sh` and exited `0` (`production`), `2` (missing arg), and `1` (`testing`).

Parameter expansion (Laboratory 05):

```bash
for script in modules/02-bash-fundamentals/05-parameter-expansions/scripts/*.sh; do
    /opt/homebrew/bin/bash -n "$script"
done

/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/01-default-values.sh
REGION="" DEBUG=1 /opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/01-default-values.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/02-string-length.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/02-string-length.sh devops
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/03-substring-extraction.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/04-prefix-suffix-removal.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/05-string-substitution.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/06-case-modification.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/07-pattern-case-modification.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/08-indirect-expansion.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/09-dynamic-configuration.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/10-safe-indirect-expansion.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/11-positional-parameter-expansion.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/12-unset-vs-empty-parameter.sh ""
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/13-required-positional-parameters.sh payment-api production
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/13-required-positional-parameters.sh
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/14-default-assignment.sh billing-api
/opt/homebrew/bin/bash modules/02-bash-fundamentals/05-parameter-expansions/scripts/15-alternate-values.sh
```

Observed behavior:

- All 15 scripts passed `bash -n` syntax validation under GNU Bash 5.3.20.
- `01-default-values.sh` confirmed `:-` vs. `-` (`REGION=""` stayed empty while unset fell back to `europe-west1`), `:=` assignment, and `:+` (`DEBUG=1` → `enabled`, unset → `disabled`).
- `02-string-length.sh` measured variable lengths (`11`, `10`, `0`) and guarded `$1` safely (`0` without arg, `6` for `devops`).
- `03-substring-extraction.sh` extracted positive slices (`payment`, `prod`, `2`) and negative offset `${APPLICATION: -3}` (`api`).
- `04-prefix-suffix-removal.sh` validated `#`, `##`, `%`, `%%` extracting basename `payment-api.tar.gz` and extension `gz`.
- `05`–`07` validated single vs. global string substitution (`billing-api-payment` vs. `billing-api-billing`), full/first case conversion (`^`, `^^`, `,`, `,,`), and pattern-filtered case conversion (`Payment-aPi`, `PaYMENT-aPI-v2`).
- `08`–`10` validated indirect expansion `${!VARIABLE_NAME}`, dynamic `${ENVIRONMENT^^}_URL` lookup (`https://staging.example.com`), and `[[ -v "$VARIABLE_NAME" ]]` existence guards.
- `11`–`15` validated positional defaults, unset vs. empty `:-` vs. `-` (`""` stayed empty without colon), fail-fast `:?` (`exit 0` with valid args, `exit 1` with custom error when missing), `:=` default assignment, and `+` vs. `:+` across unset, empty, and populated states.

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
