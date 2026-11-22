# Development Environment Versions

Last verified: 2026-11-06

## Host System

| Component | Verified Version / Value |
|---|---|
| Operating System | macOS 27.0.1 |
| Build | 26A434 |
| Architecture | ARM64 |
| Git | 2.54.0 (Apple Git-157) |
| Homebrew | 7.0.12 |
| Homebrew Prefix | `/opt/homebrew` |
| Default Login Shell | Zsh 5.9 |

## Bash Interpreters

| Interpreter | Version | Path | Purpose |
|---|---|---|---|
| macOS System Bash | 3.2.57 | `/bin/bash` | Compatibility reference |
| Homebrew GNU Bash | 5.3.20 | `/opt/homebrew/bin/bash` | Primary development interpreter |

## Course Reference Environment

- Primary Bash reference: GNU Bash 5.x.
- Linux reference platform: Ubuntu LTS.
- Local development platform: macOS on Apple Silicon.
- macOS Bash 3.2 compatibility will be considered when relevant.

## Compatibility Policy

The course does not assume identical behavior across all Bash versions.

Features introduced after Bash 3.2 must be identified when they are used. Labs will state their Bash version requirements whenever compatibility matters.

Ubuntu LTS setup and verification will be documented in a dedicated environment setup guide.

## Verification Notes

All versions and paths above were obtained from commands executed on the development machine.

These values describe the verified local environment, not universal course requirements.
