#!/usr/bin/env bash

#function Fundamentals
# A function is a block of code that performs a specific task.
# Functions are used to organize code and make it reusable.
# Functions can take arguments and return values.

security_check() {
    printf '\n'
    printf '%s\n' \
        '==============================' \
        '        SECURITY CHECK' \
        '===============================' \
        'Running security validation...' \
        'Security validation completed.'

}

security_check
