// SPDX-FileCopyrightText: 2026 Tuong Nguyen Ha <nguyenpanda.com>
// SPDX-License-Identifier: MIT

/**
 * @file    info.h
 * @author  Tuong Nguyen Ha (nguyenpanda)
 * @brief   Diagnostic and informational print functions for NPScheduler.
 * @date    2026-03-13
 * @version 0.0.0
 * 
 * @copyright Copyright (c) 2026 Tuong Nguyen Ha (nguyenpanda)
 */

#ifndef NPSCHED_UTILS_INFO_H
#define NPSCHED_UTILS_INFO_H

/** @namespace npsched */
namespace npsched {

/** @namespace npsched::utils */
namespace utils {

/**
 * @brief Prints current build mode information (Debug/Release).
 * 
 * This function detects if the project was built in Debug or Release mode
 * and prints the status to the standard output.
 */
void build_info();

/**
 * @brief Prints OpenMP status and configuration.
 * 
 * Displays whether OpenMP is enabled and relevant environment details
 * if parallel support is active.
 */
void omp_info();

} // namespace utils

} // namespace npsched

#endif // NPSCHED_UTILS_INFO_H
