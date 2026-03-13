#!/bin/bash
# Build NPSched in Release mode (Optimized)

set -e

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# Determine number of CPU cores
if [[ "$OSTYPE" == "darwin"* ]]; then
    NPROC=$(sysctl -n hw.ncpu)
else
    NPROC=$(nproc 2>/dev/null || echo 4)
fi

cd "$PROJECT_ROOT"

echo -e "\033[1;92m[NPSched] Configuring Release build...\033[0m"
cmake -G Ninja -B build \
    -DCMAKE_BUILD_TYPE=Release \
    -DBUILD_SHARED_LIBS=OFF

echo -e "\033[1;92m[NPSched] Compiling with $NPROC cores...\033[0m"
cmake --build build -j "$NPROC"
