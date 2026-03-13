# NPSched

**NPSched** (**NguyenPanda Scheduler**) is a high-performance `C++23` framework engineered for the rigorous evaluation of work-stealing scheduling algorithms. Tailored for modern HPC architectures, it provides a sophisticated infrastructure for benchmarking task distribution efficiency across heterogeneous hardware environments. Future iterations aim to extend these capabilities to distributed systems via `OpenMPI` integration.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE.txt)
![C++ Standard](https://img.shields.io/badge/C%2B%2B-23-blue.svg)
![Build System](https://img.shields.io/badge/Build-CMake%20%2F%20Ninja-orange.svg)

---

## 🛠️ Quick Start

### 1. Prerequisites

Ensure your system meets the following requirements:

* **Compiler**: GCC 13+, Clang 16+, or AppleClang 15+ (C++23 support required).
* **Build Tools**: [CMake](https://cmake.org/) (v4.0+) and [Ninja](https://ninja-build.org/).

### 2. Setup and Build

```bash
# Clone the repository with submodules
git clone --recursive https://github.com/nguyenpanda/npsched.git
cd npsched

# Build in Release mode for maximum performance
./bin/release.sh
```

### 3. Run Verification

```bash
# Run unit tests
./bin/test.sh

# Run benchmarks
./build/bin/npsched_benchmarks
```

---

## 📂 Project Structure

| Directory | Description |
| :--- | :--- |
| `include/` | Public header files and API definitions. |
| `src/` | Core library implementation. |
| `test/` | Unit tests using Google Test. |
| `benchmark/` | Performance benchmarks using Google Benchmark. |
| `tool/` | Developer utilities and inspection tools. |
| `external/` | Third-party submodules and persistent build artifacts. |
| `bin/` | Automation scripts for the development lifecycle. |

---

## 📖 Documentation

For comprehensive details on environment configuration, advanced build options, and architecture-specific tuning, please refer to:
 **[BUILDING.md](BUILDING.md)**

---

## ⚖️ License

This project is licensed under the **MIT License**. See the [LICENSE.txt](LICENSE.txt) file for details.

Developed with 🐼 by **Tuong Nguyen Ha** | [nguyenpanda.com](https://nguyenpanda.com)
