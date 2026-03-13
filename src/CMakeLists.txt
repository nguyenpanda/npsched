# SPDX-FileCopyrightText: 2026 Hà Tường Nguyên <nguyenpanda.com>
# SPDX-License-Identifier: MIT

# --- Library Definition ---
add_library(npsched_core)
add_library(NPSched::npsched_core ALIAS npsched_core)

target_sources(npsched_core
    PRIVATE
        # utils.h
        npsched/utils/info.cpp
    PUBLIC
        FILE_SET HEADERS
        BASE_DIRS ${CMAKE_SOURCE_DIR}/include
        FILES
            ${CMAKE_SOURCE_DIR}/include/npsched/npsched.h
            # diagnosis.h
            ${CMAKE_SOURCE_DIR}/include/npsched/diagnosis.h
            ${CMAKE_SOURCE_DIR}/include/npsched/diagnosis/build.h
            # utils.h
            ${CMAKE_SOURCE_DIR}/include/npsched/utils.h
            ${CMAKE_SOURCE_DIR}/include/npsched/utils/info.h
            ${CMAKE_SOURCE_DIR}/include/npsched/utils/colors.h
)

configure_hpc_architecture_flags(npsched_core)
configure_build_macros(npsched_core)

# --- Include Directories ---
target_include_directories(npsched_core 
    PUBLIC 
        $<BUILD_INTERFACE:${CMAKE_SOURCE_DIR}/include>
        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

# --- Dependencies ---
if(OpenMP_CXX_FOUND)
    target_link_libraries(npsched_core PUBLIC OpenMP::OpenMP_CXX)
    target_compile_definitions(npsched_core PUBLIC NPSCHED_OMP)
endif()

# --- Installation ---
install(TARGETS npsched_core
    EXPORT NPSchedTargets
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
    INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
    FILE_SET HEADERS DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
)

# Export targets for downstream use
install(EXPORT NPSchedTargets
    FILE NPSchedTargets.cmake
    NAMESPACE NPSched::
    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/NPSched
)
