# SPDX-FileCopyrightText: 2026 Hà Tường Nguyên <nguyenpanda.com>
# SPDX-License-Identifier: MIT

# Macro to configure build-specific preprocessor definitions
macro(configure_build_macros TARGET_NAME)
    target_compile_definitions(${TARGET_NAME} PRIVATE 
        $<$<CONFIG:Debug>:NPSCHED_DEBUG>
        $<$<CONFIG:Release>:NPSCHED_RELEASE>
        NPSCHED_VERSION="${PROJECT_VERSION}"
        NPSCHED_VERSION_MAJOR=${PROJECT_VERSION_MAJOR}
        NPSCHED_VERSION_MINOR=${PROJECT_VERSION_MINOR}
        NPSCHED_VERSION_PATCH=${PROJECT_VERSION_PATCH}
    )
endmacro()
