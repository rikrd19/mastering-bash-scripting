# Mastering Bash Scripting — Roadmap

## Course Status

The course is developed incrementally. A module is considered complete only
when its learning objectives, laboratories, validation scenarios, and
documentation have been reviewed.

| Module | Subject | Practical Project | Status |
|---|---|---|---|
| 00 | Environment & Prerequisites | Environment Checker | Completed |
| 01 | Variables, Environment & Process Isolation | Deployment Workspace Initializer | In Progress |
| 02 | Bash Fundamentals | Workspace Validator | Planned |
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

**Status: In Progress**

Official laboratories currently present:

- Source vs. independent execution.
- Script arguments and defensive CLI validation.
- Idempotent workspace initialization.

Historical experiments preserved for consultation:

- Variables and environment inheritance.
- Source and independent process execution.
- Script arguments and parameters.
- Local variables, readonly variables, and dynamic scoping.
- Subshells and command substitution.
- Exit statuses, error handling, and idempotency.

Remaining work:

- Review and integrate the historical concepts into the official learning sequence.
- Develop and validate the official laboratories for variable scope and function behavior.
- Develop and validate the official laboratories for subshells and command substitution.
- Develop and validate the official laboratories for exit statuses and error handling.
- Synchronize module documentation and command records.
- Complete the module assessment.

## Modules 02–11 — Planned Development

### Module 02 — Bash Fundamentals
Develop the practical foundations of Bash syntax, conditions, loops, functions, and control structures.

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
- Preserve historical experiments as reference material.
- Keep official laboratories separate from historical material.
- Record only execution results supported by actual validation.
- Avoid marking incomplete work as completed.
- Maintain consistent naming, documentation, and Git commit practices.
