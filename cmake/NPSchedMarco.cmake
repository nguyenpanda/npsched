# SPDX-FileCopyrightText: 2026 Hà Tường Nguyên <nguyenpanda.com>
# SPDX-License-Identifier: MIT

include(CheckCXXCompilerFlag)

macro(configure_hpc_architecture_flags TARGET_NAME)
    message(STATUS "[NPSched] PROBING MAXIMUM HARDWARE OPTIMIZATION: ${TARGET_NAME}")

    if(WIN32)
        message(FATAL_ERROR "[NPSched] Windows is not supported. This project is optimized for Unix-like HPC environments.")
    endif()

    # --- Global Warning Configuration ---
    target_compile_options(${TARGET_NAME} PRIVATE -Wall -Wextra -Wpedantic -Wshadow)

    # --- Global Performance Optimizations (Release Mode Only) ---
    if(CMAKE_BUILD_TYPE STREQUAL "Release" OR CMAKE_BUILD_TYPE STREQUAL "RelWithDebInfo")
        message(STATUS "  [*] Mode: High-Performance Release")

        target_compile_options(${TARGET_NAME} PRIVATE -O3)

        # -march=native: Pinpoint tuning for the local CPU instructions
        if(NOT APPLE_UNIVERSAL)
            check_cxx_compiler_flag("-march=native" HAS_MARCH_NATIVE)
            if(HAS_MARCH_NATIVE)
                target_compile_options(${TARGET_NAME} PRIVATE -march=native)
                message(STATUS "  [+] Tuning: -march=native (Local CPU pinpointing)")
            endif()
        endif()

        # -ffast-math: Significant speedup by relaxing IEEE floating-point math rules
        check_cxx_compiler_flag("-ffast-math" HAS_FAST_MATH)
        if(HAS_FAST_MATH)
            target_compile_options(${TARGET_NAME} PRIVATE -ffast-math)
            message(STATUS "  [+] Math: -ffast-math (Aggressive arithmetic enabled)")
        endif()
        
        # -flto: Link-Time Optimization (Whole-program optimization)
        check_cxx_compiler_flag("-flto" HAS_FLTO)
        if(HAS_FLTO)
            target_compile_options(${TARGET_NAME} PRIVATE -flto)
            set_property(TARGET ${TARGET_NAME} PROPERTY INTERPROCEDURAL_OPTIMIZATION TRUE)
            message(STATUS "  [+] LTO: Link-Time Optimization enabled")
        endif()
    endif()

    # --- Architecture-Specific SIMD Probing ---
    set(ARCH_FOUND FALSE)

    # x86_64 / AMD64 (Intel & AMD)
    if(CMAKE_SYSTEM_PROCESSOR MATCHES "x86_64|AMD64")
        set(ARCH_FOUND TRUE)
        target_compile_definitions(${TARGET_NAME} PRIVATE NPSCHED_ARCH_X86)
        message(STATUS "  [*] Arch: x86_64 / AMD64")

        # Probe for AVX-512 (Advanced Vector Extensions)
        check_cxx_compiler_flag("-mavx512f -mavx512cd -mavx512bw -mavx512dq -mavx512vl" HAS_AVX512)
        if(HAS_AVX512)
            target_compile_options(${TARGET_NAME} PRIVATE -mavx512f -mavx512cd -mavx512bw -mavx512dq -mavx512vl)
            target_compile_definitions(${TARGET_NAME} PRIVATE NPSCHED_HAS_AVX512)
            message(STATUS "  [+] SIMD: AVX-512 Full Suite enabled (-mavx512f -mavx512cd -mavx512bw -mavx512dq -mavx512vl)")
        else()
            # Fallback to AVX2 + FMA (Fused Multiply-Add)
            check_cxx_compiler_flag("-mavx2 -mfma" HAS_AVX2)
            if(HAS_AVX2)
                target_compile_options(${TARGET_NAME} PRIVATE -mavx2 -mfma)
                message(STATUS "  [+] SIMD: AVX2 + FMA enabled")
            endif()
        endif()
    
    # --- ARM64 (Apple Silicon & ARM Servers) ---
    elseif(CMAKE_SYSTEM_PROCESSOR MATCHES "arm64|aarch64")
        set(ARCH_FOUND TRUE)
        target_compile_definitions(${TARGET_NAME} PRIVATE NPSCHED_ARCH_ARM)
        message(STATUS "  [*] Arch: ARM64")

        # CHECK: Must specific tuning for Apple Silicon M-Series
        if(APPLE)
            check_cxx_compiler_flag("-mcpu=apple-m1" HAS_APPLE_M)
            if(HAS_APPLE_M)
                target_compile_options(${TARGET_NAME} PRIVATE -mcpu=apple-m1)
                message(STATUS "  [+] Arch: Apple Silicon hardware tuning enabled")
            endif()
        endif()

        # Check for SVE (Scalable Vector Extension)
        check_cxx_compiler_flag("-march=armv8-a+sve" HAS_SVE)
        if(HAS_SVE)
            target_compile_options(${TARGET_NAME} PRIVATE -march=armv8-a+sve)
            target_compile_definitions(${TARGET_NAME} PRIVATE NPSCHED_HAS_SVE)
            message(STATUS "  [+] SIMD: ARM SVE enabled")
        else()
            # Fallback to standard NEON
            check_cxx_compiler_flag("-march=armv8-a+simd" HAS_NEON)
            if(HAS_NEON)
                target_compile_options(${TARGET_NAME} PRIVATE -march=armv8-a+simd)
                message(STATUS "  [+] SIMD: ARM NEON enabled")
            endif()
        endif()
    endif()

    # --- Fallback Warning ---
    if(NOT ARCH_FOUND)
        message(WARNING "[NPSched] Unsupported architecture: ${CMAKE_SYSTEM_PROCESSOR}. Falling back to generic build.")
    endif()

    # --- MacOS Universal Binary Handling ---
    if(APPLE AND CMAKE_OSX_ARCHITECTURES)
        set(APPLE_UNIVERSAL TRUE)
        message(STATUS "  [!] Info: Universal Binary build. Specific native tuning limited.")
    endif()
endmacro()
