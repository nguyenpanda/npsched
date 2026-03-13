#!/bin/bash
# Run project unit tests

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

if [ ! -d "$PROJECT_ROOT/build" ]; then
    echo -e "\033[1;92m[NPSched] Build directory not found. Initializing Debug build...\033[0m"
    "$SCRIPT_DIR/debug.sh"
fi

cd "$PROJECT_ROOT/build"
echo -e "\033[1;92m[NPSched] Running tests...\033[0m"
ctest --output-on-failure "$@"
