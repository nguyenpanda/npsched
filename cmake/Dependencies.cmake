# SPDX-FileCopyrightText: 2026 Hà Tường Nguyên <nguyenpanda.com>
# SPDX-License-Identifier: MIT

# Set persistent build and install directories for dependencies
get_filename_component(NPSCHED_EXT_BASE_DIR "${PROJECT_SOURCE_DIR}/external" REALPATH)
set(NPSCHED_EXT_INSTALL_DIR "${NPSCHED_EXT_BASE_DIR}/install")

# Determine number of cores for parallel builds
include(ProcessorCount)
ProcessorCount(NPSCHED_CPU_COUNT)
if(NPSCHED_CPU_COUNT EQUAL 0)
    set(NPSCHED_CPU_COUNT 4)
endif()

# Function to build and install a submodule dependency
function(npsched_build_submodule name submod_dir cmake_args)
    set(submod_path "${NPSCHED_EXT_BASE_DIR}/${submod_dir}")
    set(build_path "${NPSCHED_EXT_BASE_DIR}/${submod_dir}-build")
    
    if(NOT EXISTS "${submod_path}/CMakeLists.txt")
        message(FATAL_ERROR "[NPSched] Submodule directory '${submod_path}' is empty. Run 'git submodule update --init --recursive'")
    endif()

    message(STATUS "[NPSched] Building and installing dependency '${name}' to ${NPSCHED_EXT_INSTALL_DIR} using ${NPSCHED_CPU_COUNT} cores...")
    
    # Configure
    execute_process(
        COMMAND ${CMAKE_COMMAND} -S "${submod_path}" -B "${build_path}"
                "-DCMAKE_INSTALL_PREFIX=${NPSCHED_EXT_INSTALL_DIR}"
                -DCMAKE_BUILD_TYPE=Release
                -DBUILD_SHARED_LIBS=OFF
                ${cmake_args}
                -G "${CMAKE_GENERATOR}"
        RESULT_VARIABLE result
    )
    if(result)
        message(FATAL_ERROR "[NPSched] Failed to configure ${name}")
    endif()
    
    # Build and Install
    execute_process(
        COMMAND ${CMAKE_COMMAND} --build "${build_path}" --target install --config Release -j ${NPSCHED_CPU_COUNT}
        RESULT_VARIABLE result
    )
    if(result)
        message(FATAL_ERROR "[NPSched] Failed to build/install ${name}")
    endif()
endfunction()

# Google Test
if(NPSCHED_BUILD_TESTS)
    if(NOT EXISTS "${NPSCHED_EXT_INSTALL_DIR}/lib/libgtest.a")
        npsched_build_submodule(GTest "googletest" "-DINSTALL_GTEST=ON")
    endif()
    
    find_package(Threads REQUIRED)

    # Manually define targets
    if(NOT TARGET GTest::gtest)
        add_library(GTest::gtest STATIC IMPORTED GLOBAL)
        set_target_properties(GTest::gtest PROPERTIES
            IMPORTED_LOCATION "${NPSCHED_EXT_INSTALL_DIR}/lib/libgtest.a"
            INTERFACE_INCLUDE_DIRECTORIES "${NPSCHED_EXT_INSTALL_DIR}/include"
        )
        
        add_library(GTest::gtest_main STATIC IMPORTED GLOBAL)
        set_target_properties(GTest::gtest_main PROPERTIES
            IMPORTED_LOCATION "${NPSCHED_EXT_INSTALL_DIR}/lib/libgtest_main.a"
            INTERFACE_LINK_LIBRARIES "GTest::gtest;Threads::Threads"
            INTERFACE_INCLUDE_DIRECTORIES "${NPSCHED_EXT_INSTALL_DIR}/include"
        )
    endif()
    
    list(APPEND CMAKE_MODULE_PATH "${NPSCHED_EXT_BASE_DIR}/googletest/googletest/cmake")
    include(GoogleTest)
endif()

# Google Benchmark
if(NPSCHED_BUILD_BENCHMARKS)
    if(NOT EXISTS "${NPSCHED_EXT_INSTALL_DIR}/lib/libbenchmark.a")
        npsched_build_submodule(benchmark "googlebenchmark" 
            "-DBENCHMARK_ENABLE_TESTING=OFF;-DBENCHMARK_ENABLE_INSTALL=ON;-DBENCHMARK_ENABLE_GTEST_TESTS=OFF"
        )
    endif()
    
    find_package(Threads REQUIRED)

    if(NOT TARGET benchmark::benchmark)
        add_library(benchmark::benchmark STATIC IMPORTED GLOBAL)
        set_target_properties(benchmark::benchmark PROPERTIES
            IMPORTED_LOCATION "${NPSCHED_EXT_INSTALL_DIR}/lib/libbenchmark.a"
            INTERFACE_INCLUDE_DIRECTORIES "${NPSCHED_EXT_INSTALL_DIR}/include"
        )
        
        add_library(benchmark::benchmark_main STATIC IMPORTED GLOBAL)
        set_target_properties(benchmark::benchmark_main PROPERTIES
            IMPORTED_LOCATION "${NPSCHED_EXT_INSTALL_DIR}/lib/libbenchmark_main.a"
            INTERFACE_LINK_LIBRARIES "benchmark::benchmark;Threads::Threads"
            INTERFACE_INCLUDE_DIRECTORIES "${NPSCHED_EXT_INSTALL_DIR}/include"
        )
    endif()
endif()

# Open Multi-Processing (OpenMP)
if(NPSCHED_OMP)
    if(APPLE)
        # MacOS-specific search for Homebrew libomp
        find_program(BREW_BIN brew)
        if(BREW_BIN)
            execute_process(COMMAND ${BREW_BIN} --prefix libomp OUTPUT_VARIABLE LIBOMP_PREFIX OUTPUT_STRIP_TRAILING_WHITESPACE)
            set(OpenMP_ROOT "${LIBOMP_PREFIX}")
        endif()
    endif()

    find_package(OpenMP)
    if(OpenMP_CXX_FOUND)
        message(STATUS "[NPSched] OpenMP enabled (v${OpenMP_CXX_VERSION})")
    else()
        message(WARNING "[NPSched] OpenMP requested but not found. Building without parallel support.")
        set(NPSCHED_OMP OFF)
    endif()
else()
    message(STATUS "[NPSched] OpenMP disabled by user.")
endif()
