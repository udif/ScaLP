# Find LPSolve
# This module finds the LPSolve Package

if(NOT LPSOLVE_ROOT_DIR)
    message(STATUS "LPSolve Root Dir not set by user, trying default: /opt/lp_solve_5.5/")
    set(LPSOLVE_ROOT_DIR "/opt/lp_solve_5.5/" CACHE PATH "Path to LPSolve-installation-directory")
endif()

# Get Version Number of LPSolve
STRING(REGEX MATCH "[0-9]+\\.[0-9]+" LPSOLVE_VERSION ${LPSOLVE_ROOT_DIR})

find_path(LPSOLVE_INCLUDE_DIR lp_lib.h
        HINTS ${LPSOLVE_ROOT_DIR}/include ${LPSOLVE_ROOT_DIR}
        )
#message(STATUS "LPSolve Headers: ${LPSOLVE_INCLUDE_DIR}")

find_library(LPSOLVE_LIBRARY lpsolve55
        HINTS ${LPSOLVE_ROOT_DIR}/lib
        )
#message(STATUS "LPSolve Library: ${LPSOLVE_LIBRARY}")

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(LPSolve
        DEFAULT_MSG
        LPSOLVE_LIBRARY
        LPSOLVE_INCLUDE_DIR )

IF (LPSOLVE_FOUND)
    message(STATUS "Found LPSolve version: ${LPSOLVE_VERSION}")
    set(USE_LPSOLVE ON CACHE BOOL "Switching LPSolve on")
    SET(LPSOLVE_INCLUDE_DIRS ${LPSOLVE_INCLUDE_DIR})
    SET(LPSOLVE_LIBRARIES ${LPSOLVE_LIBRARY})
    IF (CMAKE_SYSTEM_NAME STREQUAL "Linux")

    ENDIF (CMAKE_SYSTEM_NAME STREQUAL "Linux")
ENDIF (LPSOLVE_FOUND)

mark_as_advanced(LPSOLVE_INCLUDE_DIR LPSOLVE_LIBRARY)