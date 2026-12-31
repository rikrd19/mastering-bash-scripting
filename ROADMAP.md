# Mastering Bash Scripting — Roadmap

## Course Status

The course is developed incrementally. A module is considered complete only
when its learning objectives, laboratories, validation scenarios, and
documentation have been reviewed.

| Module | Subject | Practical Project | Status |
|---|---|---|---|
| 00 | Environment & Prerequisites | Environment Checker | Completed |
| 01 | Variables, Environment & Process Isolation | Deployment Workspace Initializer | Completed |
| 02 | Bash Fundamentals | Workspace Validator | In Progress |
| 03 | Files, Processes & Permissions | File Audit Tool | Planned |
| 04 | Backup & Recovery Automation | Smart Backup | Planned |
| 05 | Text Processing & Log Analysis | Log Analyzer | Planned |
| 06 | Defensive Bash & CLI Design | Professional CLI Tool | Planned |
| 07 | Testing, Debugging & Code Quality | Automated Test Suite | Planned |
| 08 | DevOps Tool Integrations | CI Pipeline Runner | Planned |
| 09 | Operational Automation & Reliability | Operations Task Runner | Planned |
| 10 | Advanced Bash for DevSecOps | Secure Automation Toolkit | Planned |
| 11 | Final Capstone | DevOps Automation Toolkit | Planned |

## Module 00 — Environment & Prerequisites

**Status: Completed**

Practical components:

- Basic execution environment inspection.
- Bash version compatibility checks.
- Defensive execution using strict-mode options.
- Interpreter selection and PATH resolution.

Validated topics:

- Bash interpreter identification and version information.
- GNU Bash 5.3 and macOS Bash 3.2 compatibility checks.
- Command failure and exit-status behavior.
- `/usr/bin/env` executable resolution through PATH.
- Temporary test environment creation and cleanup with traps.

## Module 01 — Variables, Environment & Process Isolation

**Status: Completed**

Completed laboratories:

- `01-source-vs-execution`: environment inheritance and `source` vs. independent execution.
- `02-script-arguments`: positional parameters and defensive CLI validation.
- `03-idempotent-automation`: idempotent workspace initialization (`mkdir -p`) vs. non-idempotent failure.
- `04-variable-scope-and-functions`: functions, `local`, `readonly`, dynamic scoping, variable shadowing, and explicit parameter passing.
- `05-subshell-and-command-substitution`: subshells vs. command groups (`$$` vs. `$BASHPID`), `$(...)` vs. backticks, trailing newline stripping, exit status persistence, and `stdout`/`stderr` (`2>&1`) redirection.
- `06-exit-status-and-error-handling`: `$?`, `return` vs. `exit`, `set -e` exceptions, `set -u`, and `set -o pipefail`.
- `07-trap-and-cleanup`: `EXIT`, `ERR`, `SIGINT` (`130`), `SIGTERM` (`143`), `mktemp` lifecycle cleanup, `set -Eeuo pipefail`, and fail-fast CLI validation.

## Module 02 — Bash Fundamentals

**Status: In Progress**

Completed laboratories:

- `01-loops-and-iteration`: `for`, C-style `for ((...))`, `while`, `until`, bounded polling, `break`/`continue`/`break 2`, safe globbing (`nullglob`, `dotglob`), and symlink-aware directory inspection.
- `02-arrays`: indexed arrays, element operations (`+=`, mutation, quoted `unset`), sparse array index iteration (`"${!ARRAY[@]}"`), associative arrays (`declare -A`, GNU Bash 4+), key validation (`-v` vs. `-z`), `IFS` expansion, namerefs (`local -n`), and an interactive deployment configuration manager.
- `03-conditional-statements`: `if/elif/else`, numeric and string comparisons, logical operators (`&&`, `||`, `!`), ERE regex matching (`=~`), `case` aliases/wildcards, and a defensive deployment environment CLI.
- `04-functions`: function declarations, argument validation, `return` vs. `stdout` (`$(...)`), `local`/global/nested dynamic scoping and shadowing, `"$@"` vs. `"$*"` forwarding, indexed arrays by value (`local -a`) vs. nameref (`local -n`), composed validation pipelines, and modular sourced libraries (`BASH_SOURCE[0]`, execution guards, idempotent include guards, prefixed namespaces, and `scripts/libraries/`).
- `05-parameter-expansions`: default, assigned, required, and alternate expansions (`:-`, `-`, `:=`, `:?`, `:+`, `+`), string/argument length (`${#VAR}`), substring slicing (`${VAR:offset:len}`, `${VAR: -N}`), prefix/suffix trimming (`#`, `##`, `%`, `%%`), string substitution (`/` vs. `//`), case modification (`^`, `^^`, `,`, `,,`), and guarded indirect expansion (`${!VAR}` with `[[ -v ]]`).

Remaining work:

- Expand remaining Module 02 control structures and parameter expansion topics.
- Build and validate the Module 02 practical project (Workspace Validator).
- Complete final Module 02 assessment and documentation sync.

## Modules 03–11 — Planned Development

### Module 03 — Files, Processes & Permissions
Develop automation for filesystem operations, process inspection, and permission management.

### Module 04 — Backup & Recovery Automation
Build a reliable backup workflow with validation and recovery scenarios.

### Module 05 — Text Processing & Log Analysis
Apply tools such as grep, sed, awk, and jq where appropriate to operational data.

### Module 06 — Defensive Bash & CLI Design
Build a professional command-line tool with argument parsing, input validation, and predictable error handling.

### Module 07 — Testing, Debugging & Code Quality
Introduce automated tests, debugging techniques, shellcheck, and maintainability practices.

### Module 08 — DevOps Tool Integrations
Integrate Bash automation with Git, CI/CD workflows, and selected development tools.

### Module 09 — Operational Automation & Reliability
Develop reliable operational tasks using timeouts, retries, idempotency, scheduling, and process control.

### Module 10 — Advanced Bash for DevSecOps
Apply security engineering principles to automation, including secrets handling, least privilege, input validation, and command-injection prevention.

### Module 11 — Final Capstone
Build an integrated DevOps Automation Toolkit demonstrating the engineering practices developed throughout the course.

## Module Completion Criteria

A module can be marked **Completed** only when:

1. Learning objectives and scope are documented.
2. Official laboratories are implemented and organized.
3. Scripts pass the applicable syntax checks.
4. Successful execution scenarios are validated.
5. Relevant failure scenarios are tested.
6. Observed results and commands are documented accurately.
7. Module documentation is synchronized with the repository README and command reference.
8. The final module changes are reviewed and committed.

## Development Principles

- Follow the curriculum sequentially.
- Prefer practical exercises over disconnected theoretical explanations.
- Keep all scripts, experiments, and documentation inside their corresponding official laboratories.
- Record only execution results supported by actual validation.
- Avoid marking incomplete work as completed.
- Maintain consistent naming, documentation, and Git commit practices.
