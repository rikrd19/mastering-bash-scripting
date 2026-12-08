#!/usr/bin/env bash

validate_environment(){
    printf 'Validating environment...\n'
    return 1
}

main(){
    if validate_environment; then
        printf 'SUCCESS: Environment validation passed.\n'
    else
        printf 'ERROR: Environment validation failed.\n' >&2
        return 1 # Stops only main(), not the entire script
    fi

    printf 'This message should not appear inside main.\n'
}

main
main_status="$?"

printf 'Main returned exit status: %s\n' "$main_status"
printf 'The script continues after main.\n'