#!/usr/bin/env bash

if result=$(grep "root" /etc/passwd); then 
    printf 'SUCCESS: Maching entry found.\n'
else
    printf 'ERROR: No matching entry found.\n'
fi

printf '\n======== CHANGE OF RESEARCH =============\n'

if result=$(grep "user_that_does_not_exist_123" /etc/passwd); then
    printf 'SUCCESS: Maching entry found.\n'
else
    printf 'ERROR: No matching entry found.\n'
fi