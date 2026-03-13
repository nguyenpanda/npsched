# Building and Configuration Guide

This document provides technical details for setting up the development environment, managing dependencies, and building the NPSched project across various platforms and architectures.

---

## 📋 Prerequisites

### Required Tools

* **Git**: For source control and submodule management.
* **C++ Compiler**: Must support the **C++23** standard. Verified compilers:
  * **GCC 13+**
  * **Clang 16+**
  * **AppleClang 15+**
* **CMake**: Version **4.0** or higher.
* **Ninja**: Recommended build generator for optimal performance and dependency tracking.

### Optional Dependencies

* **OpenMP**: Required for parallel execution features and multi-threaded benchmarks.
* **Doxygen**: Required to generate the API documentation.

---

## 📥 1. Installation

NPSched relies on **Git Submodules** for its core dependencies (Google Test and Google Benchmark).

### Fresh Clone

```bash
git clone --recursive https://github.com/nguyenpanda/npsched.git
cd npsched
```

### Existing Repository

If you have already cloned the repository without submodules:

```bash
git submodule update --init --recursive
```

---

## 📦 2. Dependency Management Strategy

NPSched employs a **Persistent Build Strategy** to minimize development friction.

### How it Works

1. **Isolation**: Dependencies are built and installed into `external/install/`, completely separate from the project's `build/` directory.
2. **Persistence**: Running `./bin/clean.sh` wipes your project build artifacts but **retains** the compiled third-party libraries.
3. **Automatic Detection**: The CMake configuration automatically probes `external/install/`. If dependencies are missing, it triggers a one-time build/install phase.

### Manual Reset

To force a clean re-build of all dependencies:

```bash
rm -rf external/install external/*-build
```

---

## 🏗️ 3. Build Profiles

### Release Build (Recommended for Benchmarking)

Optimized for high performance with SIMD (AVX-512/SVE) and Link-Time Optimization (LTO).

```bash
./bin/release.sh
```

*Equivalent CMake command:*

```bash
cmake -B build -S . -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build
```

### Debug Build

Includes full debug symbols and extra runtime diagnostic checks.

```bash
./bin/debug.sh
```

### Clean Artifacts

Remove project-specific build files while keeping dependencies:

```bash
./bin/clean.sh
```

---

## 🚀 4. Advanced Build Scenarios

### Apple Silicon & Universal Binaries

On macOS, you can build for specific architectures or create a universal binary:

**Native ARM64 Build:**

```bash
cmake -B build -DCMAKE_OSX_ARCHITECTURES="arm64"
```

**Intel (x86_64) via Rosetta:**

```bash
cmake -B build -DCMAKE_OSX_ARCHITECTURES="x86_64"
```

### Cross-Compilation

For cross-compiling (e.g., targeting ARM Linux from an x86 host), use a CMake toolchain file:

```bash
cmake -B build -DCMAKE_TOOLCHAIN_FILE=cmake/toolchains/arm-linux-gnueabihf.cmake
```

---

## ⚙️ 5. Configuration Options

Pass these flags during the CMake configuration step (`-D<OPTION>=<VALUE>`):

| Option | Description | Default |
| :--- | :--- | :--- |
| `NPSCHED_BUILD_TESTS` | Build the unit test suite. | `ON` |
| `NPSCHED_BUILD_BENCHMARKS` | Build the performance benchmarks. | `ON` |
| `NPSCHED_BUILD_TOOLS` | Build developer inspection tools. | `ON` |
| `NPSCHED_OMP` | Enable OpenMP parallel support. | `ON` |
| `BUILD_SHARED_LIBS` | Build the core as a shared library. | `OFF` |

---

## 🧪 6. Verification and Benchmarking

### Unit Testing

We use **Google Test** for behavioral verification.

```bash
# Run all tests via helper
./bin/test.sh

# Manual run via ctest
cd build && ctest --output-on-failure
```

### Performance Benchmarking

We use **Google Benchmark** for micro-benchmarking.

```bash
./build/bin/npsched_benchmarks
```

---

## 📚 7. API Documentation

API documentation is extracted from source comments using **Doxygen**.

```bash
./bin/doc.sh
```

The resulting documentation will be located at `doc/html/index.html`.

---

## ❓ Troubleshooting

### OpenMP Detection (macOS)

If you use Homebrew's `libomp` and CMake fails to locate it, manually provide the path:

```bash
cmake -B build -S . -DOpenMP_ROOT=$(brew --prefix libomp)
```

### Compiler Mismatch

Ensure you are using a C++23 compatible compiler. You can explicitly set the compiler via environment variables:

```bash
export CC=gcc-13
export CXX=g++-13
./bin/release.sh
```

---

*For architectural overview and design patterns, please refer to the `doc/` directory.*
