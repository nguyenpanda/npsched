#!/bin/bash
# Run the NPSched executable

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

if [ ! -f "$PROJECT_ROOT/build/bin/NPSched" ]; then
    echo -e "\033[1;91m[Error] NPSched executable not found. Please build the project first.\033[0m"
    exit 1
fi

echo -e "\033[1;92m[NPSched] Executing binary...\033[0m"
"$PROJECT_ROOT/build/bin/NPSched" "$@"
