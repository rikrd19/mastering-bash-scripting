# Mastering Bash Scripting

**PROFESSIONAL TRAINING & PRACTICAL ASSESSMENT**

Professional Automation for DevOps and DevSecOps Engineering.

## Overview

Mastering Bash Scripting is a practical training repository focused on professional Bash scripting for DevOps, DevSecOps, infrastructure automation, and security engineering.

The course progresses from interpreter fundamentals and shell execution models to defensive automation, testing, operational reliability, and a final engineering capstone.

Each module combines technical explanations, executable laboratories, practical exercises, and evidence-based validation.

## Learning Objectives

By completing this course, learners will be able to:

- Understand Bash execution, interpreters, processes, and environment inheritance.
- Build reusable scripts using variables, functions, and positional arguments.
- Design defensive command-line interfaces.
- Automate filesystem and operational tasks safely.
- Handle standard input, standard output, standard error, and exit statuses.
- Implement idempotent and failure-aware automation.
- Debug, test, and maintain Bash scripts.
- Integrate shell automation into DevOps and DevSecOps workflows.
- Apply secure scripting practices and understand Bash limitations.

## Curriculum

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

## Technology Stack

- GNU Bash 5.x
- Linux (Ubuntu LTS reference environment)
- macOS on Apple Silicon (development environment)
- Git and GitHub
- Visual Studio Code
- Command-line development and validation tools

## Learning Methodology

Each laboratory follows a practical engineering workflow:

1. Understand the technical problem.
2. Explore the relevant Bash behavior.
3. Implement a practical solution.
4. Validate successful execution.
5. Test failure scenarios.
6. Review the results and document the findings.

The course emphasizes reproducible execution, defensive programming, explicit error handling, and maintainable automation.

## Final Capstone Project

The final project will consolidate the course concepts into a DevOps Automation Toolkit.

It will apply defensive scripting, modular design, error handling, testing, operational reliability, and security controls.

## Assessment

Progress is evaluated through practical implementation and evidence-based validation.

Assessment criteria include:

- Correctness and reliability.
- Defensive programming.
- Maintainability and readability.
- Error handling and exit-status management.
- Security considerations.
- Testing and documentation.

Completion of this repository does not itself represent an external professional certification.

## Repository Structure

```text
mastering-bash-scripting/
├── .editorconfig
├── .gitignore
├── COMMANDS.md
├── LICENSE
├── README.md
├── ROADMAP.md
├── environment/
│   ├── README.md
│   └── version.md
└── modules/
    ├── 00-environment/
    │   ├── 01-first-script/
    │   └── labs/
    ├── 01-variables-environment/
    │   ├── 01-source-vs-execution/
    │   │   ├── scripts/
    │   │   └── experiments/
    │   ├── 02-script-arguments/
    │   │   ├── scripts/
    │   │   └── experiments/
    │   ├── 03-idempotent-automation/
    │   │   ├── README.md
    │   │   ├── scripts/
    │   │   └── experiments/
    │   ├── 04-variable-scope-and-functions/
    │   │   ├── README.md
    │   │   ├── scripts/
    │   │   └── experiments/
    │   ├── 05-subshell-and-command-substitution/
    │   │   ├── README.md
    │   │   ├── scripts/
    │   │   └── experiments/
    │   ├── 06-exit-status-and-error-handling/
    │   │   ├── README.md
    │   │   ├── scripts/
    │   │   └── experiments/
    │   └── 07-trap-and-cleanup/
    │       ├── README.md
    │       └── scripts/
    └── 02-bash-fundamentals/
        ├── 01-loops-and-iteration/
        │   ├── README.md
        │   ├── scripts/
        │   └── experiments/
        ├── 02-arrays/
        │   ├── README.md
        │   ├── scripts/
        │   └── experiments/
        ├── 03-conditional-statements/
        │   ├── README.md
        │   └── scripts/
        ├── 04-functions/
        │   ├── README.md
        │   └── scripts/
        │       └── libraries/
        └── 05-parameter-expansions/
            ├── README.md
            └── scripts/
```

Each laboratory follows a standardized layout:

- `README.md`: Technical guide, theory, execution examples, and validation checklists.
- `scripts/`: Core, reusable executable Bash scripts (`.sh`).
- `experiments/` *(optional)*: Isolated proof-of-concept scripts validating specific shell behaviors (present only in laboratories that include separate experiments).

## Development Environment

The local development environment and verified tool versions are documented in:

- `environment/README.md`
- `environment/version.md`

Ubuntu LTS is the Linux reference platform for the course. Platform-specific behavior and Bash compatibility requirements are documented when relevant.
