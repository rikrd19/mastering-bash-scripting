# Laboratory 04: Variable Scope and Functions

## Overview

This laboratory explores how Bash functions work and how variables behave within different execution contexts.

Understanding variable scope is essential when building reusable automation scripts. Poor variable management can introduce unexpected side effects, hidden dependencies, and difficult-to-debug behavior.

You will learn how to organize Bash scripts into functions, control variable visibility, protect configuration values, and pass data explicitly between functions.

## Learning Objectives

By completing this laboratory, you will be able to:

- Declare and invoke Bash functions.
- Pass arguments to functions using positional parameters.
- Distinguish global variables from local variables.
- Control variable visibility with `local`.
- Protect variables using `readonly` and `local -r`.
- Understand Bash dynamic scoping.
- Identify variable shadowing and implicit dependencies.
- Design functions using explicit parameter passing.

## 1. Function Declarations

Functions allow you to organize commands into reusable blocks.

Basic syntax:

```bash
function_name() {
    commands
}
```

Example:

```bash
#!/usr/bin/env bash

print_message() {
    printf 'Hello from a Bash function!\n'
}

print_message
```

A function is executed when its name is invoked.

## 2. Function Arguments

Bash functions can receive arguments through positional parameters.

| Parameter | Description |
|---|---|
| `$1` | First argument |
| `$2` | Second argument |
| `$3` | Third argument |
| `$#` | Number of arguments |
| `$@` | All arguments |

Example:

```bash
#!/usr/bin/env bash

deploy_application() {
    local application="$1"
    local environment="$2"

    printf 'Application: %s\n' "$application"
    printf 'Environment: %s\n' "$environment"
}

deploy_application "payment-api" "production"
```

Passing arguments explicitly makes function dependencies easier to understand.

## 3. Global and Local Variables

By default, variables declared inside Bash functions are global unless declared with `local`.

### Global variable

```bash
#!/usr/bin/env bash

configure_environment() {
    environment="production"
}

configure_environment

printf 'Environment: %s\n' "$environment"
```

The variable remains accessible after the function returns.

### Local variable

```bash
#!/usr/bin/env bash

configure_environment() {
    local environment="production"
    printf 'Inside function: %s\n' "$environment"
}

configure_environment

printf 'Outside function: %s\n' "${environment:-undefined}"
```

The variable declared with `local` is limited to the function's execution context.

## 4. Read-Only Variables

Bash allows variables to be protected against reassignment.

### Global read-only variable

```bash
readonly APPLICATION_NAME="payment-api"
```

### Local read-only variable

```bash
configure_application() {
    local -r APPLICATION_NAME="payment-api"
    printf 'Application: %s\n' "$APPLICATION_NAME"
}
```

Attempting to modify a read-only variable causes an error.

Use read-only variables for configuration values that must not change during execution.

## 5. Dynamic Scoping in Bash

Bash uses dynamic scoping for local variables.

This means a function called by another function can access a local variable declared in the caller, provided no nearer variable with the same name shadows it.

Example:

```bash
#!/usr/bin/env bash

show_environment() {
    printf 'Environment: %s\n' "$environment"
}

deploy_application() {
    local environment="production"
    show_environment
}

deploy_application
```

Although `show_environment` does not declare or receive `environment`, it can access the caller's local variable.

This behavior is known as dynamic scoping.

It can make scripts harder to maintain because a function may depend on variables that are not visible in its parameter list.

## 6. Variable Shadowing

Variable shadowing occurs when a local variable uses the same name as a variable in an outer scope.

Example:

```bash
#!/usr/bin/env bash

environment="development"

deploy_application() {
    local environment="production"
    printf 'Inside function: %s\n' "$environment"
}

deploy_application

printf 'Outside function: %s\n' "$environment"
```

The local variable temporarily takes precedence inside the function. The global variable remains unchanged.

## 7. Explicit Parameter Passing

A more maintainable approach is to pass required values as function arguments.

Example:

```bash
#!/usr/bin/env bash

show_environment() {
    local environment="$1"
    printf 'Environment: %s\n' "$environment"
}

deploy_application() {
    local environment="production"
    show_environment "$environment"
}

deploy_application
```

The dependency is explicit, making the function easier to understand, test, and reuse.

## Best Practices

- Use functions to separate responsibilities.
- Prefer `local` for temporary function variables.
- Pass dependencies explicitly through function arguments.
- Use `readonly` for values that must not change.
- Avoid relying on implicit variable inheritance.
- Use descriptive variable and function names.
- Quote variable expansions.
- Keep functions focused on a single responsibility.

## Laboratory Structure

```text
04-variable-scope-and-functions/
├── README.md
├── scripts/
└── experiments/
```

## Validation Checklist

- [ ] Functions can be declared and invoked.
- [ ] Function arguments are accessed correctly via positional parameters.
- [ ] Global variables remain accessible after function execution.
- [ ] Local variables do not leak or modify outer scopes.
- [ ] Read-only variables prevent accidental reassignment (`local -r`).
- [ ] Dynamic scoping resolution is understood down the call chain.
- [ ] Explicit parameter passing is implemented to eliminate ambient dependencies.
