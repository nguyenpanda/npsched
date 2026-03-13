# SPDX-FileCopyrightText: 2026 Hà Tường Nguyên <nguyenpanda.com>
# SPDX-License-Identifier: MIT

add_executable(npsched_tests 
    test_simple.cpp
)
target_link_libraries(npsched_tests 
    PRIVATE 
        NPSched::npsched_core
        GTest::gtest_main
)

configure_hpc_architecture_flags(npsched_tests)
configure_build_macros(npsched_tests)

include(GoogleTest)
gtest_discover_tests(npsched_tests)

install(TARGETS npsched_tests RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
