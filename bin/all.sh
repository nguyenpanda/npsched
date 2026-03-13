#!/bin/bash
# Clean, Build (Debug), and Run NPSched

set -e

# Get the directory of the script
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

cd "$PROJECT_ROOT"

echo -e "\033[1;92m[NPSched] Cleaning previous build...\033[0m"
"$SCRIPT_DIR/clean.sh"

echo -e "\033[1;92m[NPSched] Building in Debug mode...\033[0m"
"$SCRIPT_DIR/debug.sh"

echo -e "\033[1;92m[NPSched] Running NPSched...\033[0m"
"$SCRIPT_DIR/run.sh"
