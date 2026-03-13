# Architectural Overview

This document describes the architectural design of NPSched and provides guidance for extending the library with platform-specific optimizations.

---

## 🏗️ Core Philosophy

NPSched is designed as a modular, high-performance library with a focus on portability and architectural awareness. It employs a "hardware-probing" strategy during the build phase to enable specialized SIMD instructions and memory-ordering optimizations.

---

## 💻 Writing Cross-Platform Code

The library provides a set of pre-processor definitions to handle hardware-specific logic gracefully. When implementing new scheduling algorithms or primitives, use these macros to ensure portability:

```cpp
#include <npsched/utils.h>

void perform_optimization() {
#ifdef NPSCHED_ARCH_X86
  // Intel/AMD specific intrinsics (e.g., AVX-512)
  // __builtin_ia32_...
#elif defined(NPSCHED_ARCH_ARM)
  // ARM/Apple Silicon specific logic (e.g., NEON/SVE)
  // svadd_f32(...)
#else
  // Generic fallback for other architectures
#endif
}
```

### Supported Architectures

* **X86_64**: Optimized for modern Intel/AMD processors (AVX, AVX2, AVX-512).
* **ARM64**: Optimized for Apple Silicon and Graviton processors (NEON, SVE).

---

## 🧩 Module Structure

1. **Core (`src/core`)**: Implements the base work-stealing logic and task queues.
2. **Diagnosis (`src/diagnosis`)**: Provides environment introspection and build-mode verification.
3. **Utils (`src/utils`)**: Low-level platform abstractions and SIMD helpers.

---

## 🚀 Performance Considerations

* **Memory Alignment**: All performance-critical structures are padded to avoid false sharing on multi-core systems.
* **Build Modes**: Always use the **Release** build for production and benchmarking. The build system automatically probes your CPU to enable the maximum supported SIMD suite.
