# Find LPSolve
# This module finds the LPSolve Package

unset(LPSOLVE_LIBRARY CACHE)
#set(LPSOLVE_LIBRARIES "" CACHE STRING "the paths to the lp_solve libraries" FORCE)
unset(LPSOLVE_INCLUDE_DIR CACHE)
#set(LPSOLVE_INCLUDE_DIRS "" CACHE STRING "the paths to the lp_solve headers" FORCE)

if(NOT LPSOLVE_ROOT_DIR)
    message(STATUS "LPSolve Root Dir not set by user.")
else ()
    message(STATUS "LPSolve Root Dir set by user: " ${LPSOLVE_ROOT_DIR})
endif()

find_path(LPSOLVE_INCLUDE_DIR
        NAMES lp_lib.h lp_solve/lp_lib.h
        HINTS ${LPSOLVE_ROOT_DIR}/include ${LPSOLVE_ROOT_DIR}
        )
#message(STATUS "LPSolve Headers: ${LPSOLVE_INCLUDE_DIR}")

find_library(LPSOLVE_LIBRARY
        NAMES lpsolve55 lp_solve/lpsolve55
        HINTS ${LPSOLVE_ROOT_DIR}/lib ${LPSOLVE_ROOT_DIR}
        )
#message(STATUS "LPSolve Library: ${LPSOLVE_LIBRARY}")

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(LPSolve
        DEFAULT_MSG
        LPSOLVE_LIBRARY
        LPSOLVE_INCLUDE_DIR )

#message(STATUS ${DEFAULT_MSG} " -- " ${LPSOLVE_LIBRARY} " -- " ${LPSOLVE_INCLUDE_DIR})
#message(STATUS "LPSOLVE_FOUND: " ${LPSOLVE_FOUND})

IF (LPSOLVE_FOUND)
    message(STATUS "Found LPSolve")
    set(USE_LPSOLVE ON CACHE BOOL "Switching LPSolve on")
    SET(LPSOLVE_INCLUDE_DIRS ${LPSOLVE_INCLUDE_DIR})
    SET(LPSOLVE_LIBRARIES ${LPSOLVE_LIBRARY})
    IF (CMAKE_SYSTEM_NAME STREQUAL "Linux")
    ENDIF (CMAKE_SYSTEM_NAME STREQUAL "Linux")
ELSE ()
    unset(USE_LPSOLVE CACHE)
    message("LPSOLVE was not found and is not used, if you want to use it, pass LPSOLVE install directory by -DLPSOLVE_ROOT_DIR=... or the individual lib and include directories by -DLPSOLVE_LIBRARIES=... and -DLPSOLVE_INCLUDE_DIRS=...  (Header: ${LPSOLVE_INCLUDE_DIR}, Library: ${LPSOLVE_LIBRARY})")
ENDIF (LPSOLVE_FOUND)

mark_as_advanced(LPSOLVE_INCLUDE_DIR LPSOLVE_LIBRARY)