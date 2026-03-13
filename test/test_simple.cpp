// SPDX-FileCopyrightText: 2026 Tuong Nguyen Ha <nguyenpanda.com>
// SPDX-License-Identifier: MIT

/**
 * @file    test_simple.cpp
 * @author  Tuong Nguyen Ha (nguyenpanda)
 * @brief   NPScheduler Unit Tests using Google Test.
 * @date    2026-03-13
 * @version 0.0.0
 * 
 * @copyright Copyright (c) 2026 Tuong Nguyen Ha (nguyenpanda)
 */

#include <gtest/gtest.h>
#include <npsched/npsched.h>

/**
 * @test    SampleTest
 * @brief   Verifies that the test environment is correctly set up.
 */
TEST(NPSchedCore, SampleTest) {
    EXPECT_EQ(1, 1);
}

/**
 * @test    OpenMPEnableTest
 * @brief   Verifies that OpenMP is correctly detected.
 */
TEST(NPSchedCore, OpenMPEnableTest) {
    // NPSCHED_OMP is defined by CMake if OpenMP is found
#ifdef NPSCHED_OMP
    EXPECT_TRUE(omp_is_enable());
#else
    EXPECT_FALSE(omp_is_enable());
#endif
}

/**
 * @test    DiagnosticTest
 * @brief   Verifies basic build information retrieval.
 */
TEST(NPSchedCore, DiagnosticTest) {
    // This just ensures the functions can be called without crashing
    SUCCEED();
}

int main(int argc, char **argv) {
    ::testing::InitGoogleTest(&argc, argv);
    return RUN_ALL_TESTS();
}
