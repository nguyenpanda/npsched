// SPDX-FileCopyrightText: 2026 Tuong Nguyen Ha <nguyenpanda.com>
// SPDX-License-Identifier: MIT

/**
 * @file    build.h
 * @author  Tuong Nguyen Ha (nguyenpanda)
 * @brief   Diagnostic checks for build modes and dependencies.
 * @date    2026-03-13
 * @version 0.0.0
 * 
 * @copyright Copyright (c) 2026 Tuong Nguyen Ha (nguyenpanda)
 */

#ifndef NPSCHED_DIAGNOSIS_BUILD_H
#define NPSCHED_DIAGNOSIS_BUILD_H

/**
 * @def NPSCHED_DEBUG
 * @brief Defined when the project is compiled in Debug mode.
 */

/**
 * @def NPSCHED_RELEASE
 * @brief Defined when the project is compiled in Release mode.
 */

// Diagnosing Building Mode
#if defined(NPSCHED_DEBUG) && defined(NPSCHED_RELEASE)
    #error "[NPSCHED] Conflict: Both DEBUG and RELEASE flags are defined. Only one mode is allowed."
#endif // #if defined(NPSCHED_DEBUG) && defined(NPSCHED_RELEASE)
    
#if !defined(NPSCHED_DEBUG) && !defined(NPSCHED_RELEASE)
    #error "[NPSCHED] Build mode mismatch: Neither DEBUG nor RELEASE flags are defined. Please check your CMake configuration."
#endif // !#if defined(NPSCHED_DEBUG) && !defined(NPSCHED_RELEASE)

// Diagnosing Dependencies
#ifdef NPSCHED_OMP
    #include <omp.h>
    /**
     * @brief Checks if OpenMP is enabled.
     * @return 1 if enabled, 0 otherwise.
     */
    #define omp_is_enable() 1
#else // #ifdef NPSCHED_OMP
    /**
     * @brief Checks if OpenMP is enabled (Stub when disabled).
     * @return 1 if enabled, 0 otherwise.
     */
    #define omp_is_enable() 0
    /**
     * @brief Stub for omp_get_num_threads() when OpenMP is disabled.
     * @return Always returns 1.
     */
    #define omp_get_num_threads() 1
    /**
     * @brief Stub for omp_get_thread_num() when OpenMP is disabled.
     * @return Always returns 0.
     */
    #define omp_get_thread_num() 0
#endif // #ifdef NPSCHED_OMP

#endif // NPSCHED_DIAGNOSIS_BUILD_H
