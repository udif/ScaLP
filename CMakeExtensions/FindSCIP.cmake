# Find SCIP
# This module finds the SCIP solver

if(NOT SCIP_ROOT_DIR)
    message(STATUS "SCIP Root Dir not set by user, trying default: /opt/scip/scip6.0.0/")
    set(SCIP_ROOT_DIR "/opt/scip/scip6.0.0/" CACHE PATH "Path to SCIP-installation-directory")
endif()

# Get Version Number of SCIP
STRING(REGEX MATCH "[0-9]+\\.[0-9]+\\.[0-9]+" SCIP_VERSION ${SCIP_ROOT_DIR})

find_path(SCIP_INCLUDE_DIR scip/scip.h
        HINTS ${SCIP_ROOT_DIR}/include
        )
#message(STATUS "SCIP Headers: ${SCIP_INCLUDE_DIR}")

find_library(SCIP_LIBRARY scip
        HINTS ${SCIP_ROOT_DIR}/lib64
        )
#message(STATUS "SCIP Library: ${SCIP_LIBRARY}")

find_library(SOPLEX_LIBRARY soplex
        HINTS ${SCIP_ROOT_DIR}/lib64
        )
#message(STATUS "Soplex Library: ${SOPLEX_LIBRARY}")

find_library(Z_LIBRARY z
        HINTS ${SCIP_ROOT_DIR}/lib64
        )
#message(STATUS "Z Library: ${Z_LIBRARY}")

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(SCIP
        DEFAULT_MSG
        SCIP_LIBRARY SOPLEX_LIBRARY Z_LIBRARY
        SCIP_INCLUDE_DIR )

IF (SCIP_FOUND)
    message(STATUS "Found SCIP version: ${SCIP_VERSION}")
    set(USE_SCIP ON CACHE BOOL "Switching SCIP on")
    SET(SCIP_INCLUDE_DIRS ${SCIP_INCLUDE_DIR})
    SET(SCIP_LIBRARIES ${SCIP_LIBRARY} ${SCIP90_LIBRARY} ${SOPLEX_LIBRARY} ${Z_LIBRARY})
    IF (CMAKE_SYSTEM_NAME STREQUAL "Linux")

    ENDIF (CMAKE_SYSTEM_NAME STREQUAL "Linux")
ENDIF (SCIP_FOUND)

mark_as_advanced(SCIP_INCLUDE_DIR SCIP_LIBRARY SOPLEX_LIBRARY Z_LIBRARY)