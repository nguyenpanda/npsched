// SPDX-FileCopyrightText: 2026 Tuong Nguyen Ha <nguyenpanda.com>
// SPDX-License-Identifier: MIT

/**
 * @file    main.cpp
 * @author  Tuong Nguyen Ha (nguyenpanda)
 * @brief   Entry point of NPScheduler
 * @date    2026-03-13
 * @version 0.0.0
 * 
 * @copyright Copyright (c) 2026 Tuong Nguyen Ha (nguyenpanda)
 */

#include <npsched/npsched.h>
#include <iostream>

int main() {
    std::cout << "--- NPSched [C++23] ---\n";
    npsched::utils::build_info();
    npsched::utils::omp_info();
    return 0;
}
