# SPDX-FileCopyrightText: 2026 Hà Tường Nguyên <nguyenpanda.com>
# SPDX-License-Identifier: MIT

add_executable(npsched_benchmarks 
    bm_simple.cpp
)
target_link_libraries(npsched_benchmarks
    PRIVATE
        NPSched::npsched_core
        benchmark::benchmark_main
)

configure_hpc_architecture_flags(npsched_benchmarks)
configure_build_macros(npsched_benchmarks)

install(TARGETS npsched_benchmarks RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
