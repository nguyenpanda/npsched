// SPDX-FileCopyrightText: 2026 Tuong Nguyen Ha <nguyenpanda.com>
// SPDX-License-Identifier: MIT

/**
 * @file    colors.h
 * @author  Tuong Nguyen Ha (nguyenpanda)
 * @brief   ANSI escape codes for colorful console output.
 * @date    2026-03-13
 * @version 0.0.0
 * 
 * @copyright Copyright (c) 2026 Tuong Nguyen Ha (nguyenpanda)
 */

#ifndef NPSCHED_UTILS_COLORS_H
#define NPSCHED_UTILS_COLORS_H

// Color codes for console output
#define BLACK "\033[1;90m"   /**< Black bold color code */
#define RED "\033[1;91m"     /**< Red bold color code */
#define GREEN "\033[1;92m"   /**< Green bold color code */
#define YELLOW "\033[1;93m"  /**< Yellow bold color code */
#define BLUE "\033[1;94m"    /**< Blue bold color code */
#define MAGENTA "\033[1;95m" /**< Magenta bold color code */
#define CYAN "\033[1;96m"    /**< Cyan bold color code */
#define RESET "\033[0m"      /**< Reset color code */

/**
 * @brief Wraps a message with a specific ANSI color code.
 * @param color The ANSI color code macro (e.g., RED).
 * @param msg The literal string message to colorize.
 */
#define NPSHED_COLOR(color, msg) color msg RESET

/**
 * @brief Helper macro for stringification.
 */
#define TOSTRING_HELPER(x) #x

/**
 * @brief Stringifies a macro or value.
 */
#define TOSTRING(x) TOSTRING_HELPER(x)

#endif // NPSCHED_UTILS_COLORS_H
