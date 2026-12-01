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
- Organize a Bash script using functions with separate responsibilities.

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

Declaring a function does not execute it automatically.

## 2. Function Arguments

Bash functions can receive arguments through positional parameters.

| Parameter | Description |
|---|---|
| `$1` | First argument |
| `$2` | Second argument |
| `$3` | Third argument |
| `$#` | Number of arguments |
| `$@` | All positional arguments |
| `$*` | All positional arguments combined |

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

### Using `$@` and `$*`

Quoted `"$@"` preserves each positional argument as a separate word.

```bash
show_arguments() {
    printf 'Argument: %s\n' "$@"
}

show_arguments "payment-api" "production" "2.5.1"
```

Quoted `"$*"` combines the positional arguments into a single word, separated by the first character of `IFS`.

```bash
show_arguments() {
    printf 'Arguments: %s\n' "$*"
}

show_arguments "payment-api" "production" "2.5.1"
```

Use `"$@"` when forwarding arguments to another command or function and preserving their individual boundaries.

Passing arguments explicitly makes function dependencies easier to understand.

## 3. Global and Local Variables

By default, variables assigned inside Bash functions are global unless declared with `local`.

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

The variable declared with `local` belongs to the function's execution context.

A local variable can also be accessed by functions called within that context because Bash uses dynamic scoping.

### Variable shadowing

Variable shadowing occurs when a local variable uses the same name as a variable in an outer scope.

```bash
#!/usr/bin/env bash

application="payment-api"

deploy_application() {
    local application="customer-api"

    printf 'Inside: %s\n' "$application"
}

deploy_application

printf 'Outside: %s\n' "$application"
```

Expected output:

```text
Inside: customer-api
Outside: payment-api
```

The local variable temporarily takes precedence inside the function. The global variable remains unchanged.

## 4. Read-Only Variables

Bash allows variables to be protected against reassignment.

### Global read-only variable

```bash
readonly APPLICATION_NAME="payment-api"
```

### Local read-only variable

```bash
configure_application() {
    local -r application="payment-api"
    printf 'Application: %s\n' "$application"
}
```

Attempting to modify a read-only variable produces an error.

For example:

```bash
configure_deployment() {
    local -r environment="production"

    printf 'Environment: %s\n' "$environment"

    environment="development"

    printf 'New environment: %s\n' "$environment"
}
```

Bash reports a `readonly variable` error when the reassignment is attempted. In this function context, execution stops at the failed assignment, so the second `printf` is not reached. The failure does not, by itself, necessarily terminate the entire script.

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

When Bash resolves a variable reference, it searches the active function call context, including local variables in calling functions, before falling back to a global variable.

It can make scripts harder to maintain because a function may depend on variables that are not visible in its parameter list.

## 6. Explicit Parameter Passing

A more maintainable approach is to pass required values as function arguments.

Instead of relying on dynamic scoping:

```bash
show_environment() {
    printf 'Environment: %s\n' "$environment"
}
```

Pass the required value explicitly:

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

Explicit parameter passing reduces hidden dependencies and makes function behavior more predictable.

## 7. Practical Implementation: Deployment Configuration Manager

The main practical script consolidates the concepts covered in this laboratory.

**Script location:**

```text
scripts/deployment-config-manager.sh
```

The script demonstrates:

- Function declarations and invocation.
- Function arguments and positional parameters.
- Local variables.
- Read-only script configuration.
- Explicit parameter passing between functions.
- Argument-count validation.
- Separation of responsibilities using a `main` function.

### Execution

Run the script from the repository root:

```bash
modules/01-variables-environment/04-variable-scope-and-functions/scripts/deployment-config-manager.sh \
    payment-api production 2.5.1
```

Expected output:

```text
===== DEPLOYMENT CONFIGURATION =====
Application: payment-api
Environment: production
Version: 2.5.1

Preparing deployment for payment-api...
SUCCESS: Deployment configuration prepared.
```

### Argument validation

The script requires exactly three arguments.

Missing arguments:

```bash
modules/01-variables-environment/04-variable-scope-and-functions/scripts/deployment-config-manager.sh \
    payment-api production
```

Expected behavior:

- An error message is displayed.
- Usage instructions are displayed.
- The script returns exit status `1`.

### Syntax validation

```bash
bash -n modules/01-variables-environment/04-variable-scope-and-functions/scripts/deployment-config-manager.sh
```

Expected result:

```text
Syntax OK
```

## Best Practices

- Use functions to separate responsibilities.
- Prefer `local` for temporary function variables.
- Pass dependencies explicitly through function arguments.
- Use `readonly` for values that must not change.
- Avoid relying on implicit variable inheritance.
- Use descriptive variable and function names.
- Quote variable expansions.
- Use `printf` with format specifiers for predictable output.
- Keep functions focused on a single responsibility.
- Validate function inputs when they affect execution.

## Laboratory Structure

```text
04-variable-scope-and-functions/
├── README.md
├── scripts/
│   └── deployment-config-manager.sh
└── experiments/
```

## Validation Checklist

- [ ] Functions can be declared and invoked.
- [ ] Function arguments are accessed correctly via positional parameters.
- [ ] `$@` and `$*` behavior is understood.
- [ ] Global variables remain accessible after function execution.
- [ ] Local variables do not modify outer variables.
- [ ] Read-only variables prevent reassignment.
- [ ] Dynamic scoping resolution is understood down the call chain.
- [ ] Variable shadowing is correctly identified.
- [ ] Explicit parameter passing is implemented to eliminate ambient dependencies.
- [ ] The deployment configuration manager executes successfully.
- [ ] Missing arguments are handled correctly.
- [ ] Bash syntax validation passes.

## Completion Criteria

The laboratory is complete when you can explain and demonstrate how Bash functions access variables, how local scope works, how dynamic scoping affects function execution, and why explicit parameter passing produces more predictable automation.