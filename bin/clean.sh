#!/bin/bash
# Remove build artifacts

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo -e "\033[1;93m[NPSched] Removing build directory...\033[0m"
rm -rf "$PROJECT_ROOT/build"
rm -rf "$PROJECT_ROOT/html"
rm -rf "$PROJECT_ROOT/doc/html"
rm -rf "$PROJECT_ROOT/doc/latex"
