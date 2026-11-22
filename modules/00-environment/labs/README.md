# Bash Version Compatibility Test

## Objective

Verify that a script detects the Bash version and exits when the interpreter version is lower than 4.

## Tests Performed

1. GNU Bash 5.3 (Homebrew): Passed. The script continues execution.
2. macOS Bash 3.2: Passed. The script exits with status code 1.

## Key Concepts

- `BASH_VERSINFO`: Bash version information array.
- Version checks: Validate interpreter compatibility before executing version-dependent features.
- Exit status: Use a non-zero status to indicate an unsupported environment.