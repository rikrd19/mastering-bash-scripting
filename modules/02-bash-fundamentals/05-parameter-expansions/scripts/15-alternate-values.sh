#!/usr/bin/env bash

set -euo pipefail

printf '%s\n' 'Scenario 1: Variable unset'

unset DEPLOYMENT_ENVIRONMENT

printf 'Using +: <%s>\n' "${DEPLOYMENT_ENVIRONMENT+configured}"
printf 'Using :+: <%s>\n' "${DEPLOYMENT_ENVIRONMENT:+configured}"

printf '\n%s\n' 'Scenario 2: Variable empty'

DEPLOYMENT_ENVIRONMENT=""

printf 'Using +: <%s>\n' "${DEPLOYMENT_ENVIRONMENT+configured}"
printf 'Using :+: <%s>\n' "${DEPLOYMENT_ENVIRONMENT:+configured}"

printf '\n%s\n' 'Scenario 3: Variable populated'

DEPLOYMENT_ENVIRONMENT="production"

printf 'Using +: <%s>\n' "${DEPLOYMENT_ENVIRONMENT+configured}"
printf 'Using :+: <%s>\n' "${DEPLOYMENT_ENVIRONMENT:+configured}"
