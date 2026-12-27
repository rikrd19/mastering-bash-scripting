#!/usr/bin/env bash

set -euo pipefail

APPLICATION="inventory-api"

case "$APPLICATION" in
    payment-*)
        printf 'Payment application detected.\n'
        ;;

    user-???)
        printf 'User application with a three-character suffix detected.\n'
        ;;

    service-[0-9])
        printf 'Numbered service detected.\n'
        ;;

    *)
        printf 'Unknown application type.\n'
        ;;
esac
