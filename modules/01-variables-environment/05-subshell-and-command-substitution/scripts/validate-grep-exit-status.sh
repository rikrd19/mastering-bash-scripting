#!/usr/bin/env bash

result=$(grep "root" /etc/passwd)

if [[ $? -eq 0 ]]; then 
    printf 'SUCCESS: Maching entry found.\n'
else
    printf 'ERROR: No matching entry found.\n'
fi


printf '\n======== CHANGE OF RESEARCH =============\n'

result=$(grep "user_that_does_not_exist_123" /etc/passwd)

if [[ $? -eq 0 ]]; then 
    printf 'SUCCESS: Maching entry found.\n'
else
    printf 'ERROR: No matching entry found.\n'
fi