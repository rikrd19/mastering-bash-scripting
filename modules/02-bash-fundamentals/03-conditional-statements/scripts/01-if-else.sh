#!/usr/bin/env bash

set -euo pipefail

# ENVIRONMENT="production"  
ENVIRONMENT="development"     # Change the environment to development

if [[ "$ENVIRONMENT" == "production" ]]; then
    printf 'Production environment detected.\n'
else
    printf 'Non-production environment detected.\n'
fi

printf 'Environment validation completed.\n'

printf 'Exit status: %s\n' "$?"

