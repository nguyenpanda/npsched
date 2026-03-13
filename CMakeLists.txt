# SPDX-FileCopyrightText: 2026 Hà Tường Nguyên <nguyenpanda.com>
# SPDX-License-Identifier: MIT

cmake_minimum_required(VERSION 4.0)

# --- Project Definition ---
project(NPSched 
    VERSION 0.0.0 
    LANGUAGES CXX
    DESCRIPTION "Work Stealing Performance Evaluation"
    HOMEPAGE_URL "https://nguyenpanda.com"
)

# --- Build Backend Check ---
if(NOT CMAKE_GENERATOR STREQUAL "Ninja")
    message(STATUS "[NPSched] Note: This project is optimized for Ninja. Performance benchmarking may vary with other generators.")
endif()

# --- Build Configuration ---
if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    message(STATUS "[NPSched] Setting build type to 'Release' as none was specified.")
    set(CMAKE_BUILD_TYPE "Release" CACHE STRING "Choose the type of build." FORCE)
    set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS "Debug" "Release" "RelWithDebInfo" "MinSizeRel")
endif()

# Standard C++ Configuration
set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Options
option(BUILD_SHARED_LIBS "Build shared libraries instead of static" OFF)
option(NPSCHED_BUILD_TESTS "Build NPSched unit tests" ON)
option(NPSCHED_BUILD_BENCHMARKS "Build NPSched benchmarks" ON)
option(NPSCHED_BUILD_TOOLS "Build NPSched developer tools" ON)
option(NPSCHED_OMP "Enable OpenMP support" ON)

# --- Include custom logic ---
list(APPEND CMAKE_MODULE_PATH "${PROJECT_SOURCE_DIR}/cmake")
include(NPSchedMarco)
include(NPSchedConfig)

# --- Dependencies ---
set(FETCHCONTENT_BASE_DIR "${PROJECT_SOURCE_DIR}/external" CACHE PATH "Directory to store fetched dependencies")
set(FETCHCONTENT_UPDATES_DISCONNECTED ON CACHE BOOL "Don't update dependencies if they already exist in external/")
set(FETCHCONTENT_FULLY_DISCONNECTED OFF)

include(Dependencies)

# --- Output Directories ---
include(GNUInstallDirs)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${PROJECT_BINARY_DIR}/${CMAKE_INSTALL_BINDIR}")
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY "${PROJECT_BINARY_DIR}/${CMAKE_INSTALL_LIBDIR}")
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY "${PROJECT_BINARY_DIR}/${CMAKE_INSTALL_LIBDIR}")

# --- Testing ---
if(NPSCHED_BUILD_TESTS)
    enable_testing()
endif()

# --- Project Structure ---
add_subdirectory(src)

if(NPSCHED_BUILD_TOOLS)
    add_subdirectory(tool)
endif()

if(NPSCHED_BUILD_BENCHMARKS)
    add_subdirectory(benchmark)
endif()

if(NPSCHED_BUILD_TESTS)
    add_subdirectory(test)
endif()

# --- Installation ---
install(DIRECTORY doc/ DESTINATION ${CMAKE_INSTALL_DOCDIR} OPTIONAL)
install(DIRECTORY share/ DESTINATION ${CMAKE_INSTALL_DATADIR}/NPSched OPTIONAL)

if(EXISTS "${PROJECT_SOURCE_DIR}/LICENSE.txt")
    install(FILES LICENSE.txt 
            DESTINATION ${CMAKE_INSTALL_DATADIR}/NPSched
            RENAME LICENSE.txt)
endif()

if(BUILD_SHARED_LIBS)
    set(_lib_type "Shared")
else()
    set(_lib_type "Static")
endif()

# --- Summary ---
message(STATUS "------------------------------------------------")
message(STATUS " NPSched v${PROJECT_VERSION} Configuration Summary")
message(STATUS "   Build Type:       ${CMAKE_BUILD_TYPE}")
message(STATUS "   Library Type:     ${_lib_type}")
message(STATUS "   C++ Standard:     ${CMAKE_CXX_STANDARD}")
message(STATUS "   OpenMP version:   ${OpenMP_CXX_VERSION}")
message(STATUS "   Install Prefix:   ${CMAKE_INSTALL_PREFIX}")
message(STATUS "------------------------------------------------")

# --- Executable ---
add_executable(NPSched main.cpp)
configure_hpc_architecture_flags(NPSched)
configure_build_macros(NPSched)

target_link_libraries(NPSched 
    PRIVATE 
        NPSched::npsched_core
)
install(TARGETS NPSched RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
