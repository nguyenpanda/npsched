// SPDX-FileCopyrightText: 2026 Tuong Nguyen Ha <nguyenpanda.com>
// SPDX-License-Identifier: MIT

/**
 * @file    info.cpp
 * @author  Tuong Nguyen Ha (nguyenpanda)
 * @brief   Test print function
 * @date    2026-03-13
 * @version 0.0.0
 * 
 * @copyright Copyright (c) 2026 Tuong Nguyen Ha (nguyenpanda)
 */

#include "npsched/diagnosis.h"
#include "npsched/utils/info.h"
#include "npsched/utils/colors.h"

#include <iostream>

/** @namespace npsched */
namespace npsched {

/** @namespace npsched::utils */
namespace utils {

void omp_info() {
	std::cout << MAGENTA << "[NPSCHED][utils::omp_info] OpenMP Info" << RESET << std::endl;
	std::cout << "\tOpenMP Enable: " << GREEN << omp_is_enable() << RESET << std::endl;
}

void build_info() {
	std::cout << MAGENTA << "[NPSCHED][utils::build_info] Build Mode Info" << RESET << std::endl;
	
	std::cout << "\tVersion: " << YELLOW << NPSCHED_VERSION << RESET << std::endl;
	std::cout << "\tBuild Mode: " << YELLOW <<
		#ifdef NPSCHED_DEBUG
			"Debug"
		#elif NPSCHED_RELEASE
			"Release"
		#else // #ifdef NPSCHED_DEBUG
			#error "[NPSCHED] Build mode mismatch: Neither DEBUG nor RELEASE flags are defined. Please check your CMake configuration."
		#endif // #ifdef NPSCHED_DEBUG
		<< std::endl;
}

} // namespace utils

} // namespace npsched
