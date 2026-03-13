#!/bin/bash
# Generate Doxygen documentation

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

cd "$PROJECT_ROOT"

if ! command -v doxygen &> /dev/null; then
    echo -e "\033[1;91m[Error] Doxygen not found in PATH.\033[0m"
    exit 1
fi

echo -e "\033[1;92m[NPSched] Generating documentation...\033[0m"
doxygen Doxyfile

echo -e "\033[1;92m[NPSched] Documentation generated at: doc/html/index.html\033[0m"
