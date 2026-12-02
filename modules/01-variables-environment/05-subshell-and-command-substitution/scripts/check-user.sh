#!/usr/bin/env bash

grep "root" /etc/passwd

case $? in
    0)
        printf 'SUCCESS: Maching entry found.\n'
        ;;
    1)
        printf 'ERROR: No matching entry found.\n'
        ;;
    2)
        printf 'ERROR: An error occurred while executing the command.\n'
        ;;
esac

printf '\n======== NON MATCHING / INVALID OPTION =============\n'

grep "nonexistent_user" /etc/passwd

case $? in
    0)
        printf 'SUCCESS: Maching entry found.\n'
        ;;
    1)
        printf 'ERROR: No matching entry found.\n'
        ;;
    2)
        printf 'ERROR: An error occurred while executing the command.\n'
        ;;
esac


printf '\n======== NON MATCHING / INVALID OPTION =============\n'

grep --invalid-option /etc/passwd

case $? in
    0)
        printf 'SUCCESS: Maching entry found.\n'
        ;;
    1)
        printf 'ERROR: No matching entry found.\n'
        ;;
    2)
        printf 'ERROR: An error occurred while executing the command.\n'
        ;;
esac