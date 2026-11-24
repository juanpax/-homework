#!/usr/bin/env bash
set -euo pipefail

# config_file="service.conf" is actually trying to create it as a variable not as a path, validated with echo "$PWD/$config_file"
config_file="$(dirname -- "${BASH_SOURCE[0]}")/service.conf" # took the idea from https://stackoverflow.com/questions/59895/how-do-i-get-the-directory-where-a-bash-script-is-located-from-within-the-script

if [[ ! -f "$config_file" ]]; then
    printf 'Error: configuration file not found: %s\n' "$config_file" >&2
    exit 1
fi

source "$config_file"

echo "Service: $SERVICE_NAME"
echo "Environment: $ENVIRONMENT"
