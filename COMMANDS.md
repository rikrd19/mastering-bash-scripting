# Command Reference and Execution Log

This file records commands actually executed during course development.

Each entry documents the purpose, execution environment, commands, observed results, and verification status.

## Environment Verification

**Date:** 2026-11-06

**Working directory:** Repository root

**Purpose:** Identify the operating system, architecture, Git, Homebrew, Bash interpreters, and default shell.

### Commands executed

```bash
sw_vers
uname -m
git --version
brew --version | head -n 1
brew --prefix
/bin/bash --version | head -n 1
/opt/homebrew/bin/bash --version | head -n 1
zsh --version
```
