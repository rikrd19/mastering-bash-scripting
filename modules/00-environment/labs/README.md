# Module 00 — Environment and Interpreter Laboratories

This module introduces Bash execution environments, interpreter
compatibility, executable resolution, and basic defensive scripting.

## Environment Check

**Script:** `../01-first-script/system-check.sh`

**Objective:** Display basic execution environment information.

**Validated scenario:**

- GNU Bash 5.3.20: execution completed with exit status 0.

**Key concepts:**

- Current user
- Working directory
- Bash version
- Command substitution

## Laboratories

### 1. Bash Version Compatibility

**Script:** `version-guard.sh`

**Objective:** Verify that a script detects the Bash version and exits when
the interpreter version is lower than 4.

**Validated scenarios:**

- GNU Bash 5.3 (Homebrew): execution continues.
- macOS Bash 3.2: execution terminates with exit status 1.

**Key concepts:**

- `BASH_VERSINFO`
- Interpreter compatibility checks
- Exit statuses

### 2. Defensive Execution and Error Handling

**Script:** `strict-mode-guard-test.sh`

**Objective:** Demonstrate how strict-mode options affect script execution
when a command cannot be found.

**Validated scenario:**

- `set -euo pipefail` is enabled.
- The first message is displayed.
- An undefined command produces an error.
- The script terminates before displaying the second message.
- The observed exit status is 127.

**Key concepts:**

- `set -e`
- `set -u`
- `set -o pipefail`
- Command lookup failures
- Exit statuses

### 3. Path Resolution and Interpreter Selection

**Script:** `path_resolution_and_interpreter_selection.sh`

**Objective:** Demonstrate how `/usr/bin/env` locates an executable through
the directories listed in `PATH`.

**Validated scenarios:**

- Directory A appears before directory B: `BASH-A` is selected.
- Directory B appears before directory A: `BASH-B` is selected.

**Key concepts:**

- `PATH` resolution order
- `/usr/bin/env`
- Executable permissions
- Temporary test environments
- Cleanup with `trap`

## Validation

Run the scripts from the repository root:

```bash
bash modules/00-environment/01-first-script/system-check.sh
bash modules/00-environment/labs/version-guard.sh
bash modules/00-environment/labs/strict-mode-guard-test.sh
bash modules/00-environment/labs/path_resolution_and_interpreter_selection.sh
```
