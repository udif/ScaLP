# Find SCIP
# This module finds the SCIP solver

#set(SCIP_LIBRARIES "" CACHE STRING "the paths to the scip libraries")
unset(SCIP_LIBRARY CACHE)
#set(SCIP_INCLUDE_DIRS "" CACHE STRING "the paths to the scip headers")
unset(SCIP_INCLUDE_DIR CACHE)
unset(SOPLEX_LIBRARY CACHE)
unset(Z_LIBRARY CACHE)

if(NOT SCIP_ROOT_DIR)
    message(STATUS "SCIP Root Dir not set by user.")
else ()
    message(STATUS "SCIP Root Dir set by user: " ${SCIP_ROOT_DIR})
endif()

find_path(SCIP_INCLUDE_DIR scip/scip.h
        HINTS ${SCIP_ROOT_DIR}/include
        )
#message(STATUS "SCIP Headers: ${SCIP_INCLUDE_DIR}")

find_library(SCIP_LIBRARY scip
     HINTS ${SCIP_ROOT_DIR}/lib64
           ${SCIP_ROOT_DIR}/lib
)
#message(STATUS "SCIP Library: ${SCIP_LIBRARY}")

find_library(SOPLEX_LIBRARY soplex
    HINTS ${SCIP_ROOT_DIR}/lib64
          ${SCIP_ROOT_DIR}/lib
)
#message(STATUS "Soplex Library: ${SOPLEX_LIBRARY}")

find_library(Z_LIBRARY z
    HINTS ${SCIP_ROOT_DIR}/lib64
          ${SCIP_ROOT_DIR}/lib
)
#message(STATUS "Z Library: ${Z_LIBRARY}")

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(SCIP
        DEFAULT_MSG
        SCIP_LIBRARY SOPLEX_LIBRARY Z_LIBRARY
        SCIP_INCLUDE_DIR )

#message(STATUS "SCIP_FOUND: " ${SCIP_FOUND})

IF (SCIP_FOUND)
    message(STATUS "Found SCIP")
    set(USE_SCIP ON CACHE BOOL "Switching SCIP on")
    SET(SCIP_INCLUDE_DIRS ${SCIP_INCLUDE_DIR})
    SET(SCIP_LIBRARIES ${SCIP_LIBRARY} ${SCIP90_LIBRARY} ${SOPLEX_LIBRARY} ${Z_LIBRARY})
    IF (CMAKE_SYSTEM_NAME STREQUAL "Linux")
    ENDIF (CMAKE_SYSTEM_NAME STREQUAL "Linux")
ELSE()
    unset(USE_SCIP CACHE)
    message(STATUS "Switching SCIP off")
ENDIF (SCIP_FOUND)

mark_as_advanced(SCIP_INCLUDE_DIR SCIP_LIBRARY SOPLEX_LIBRARY Z_LIBRARY)
