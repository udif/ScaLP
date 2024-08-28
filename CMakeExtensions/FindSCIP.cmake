# Find SCIP
# This module finds the SCIP solver

#set(SCIP_LIBRARIES "" CACHE STRING "the paths to the scip libraries")
unset(SCIP_LIBRARY CACHE)
#set(SCIP_INCLUDE_DIRS "" CACHE STRING "the paths to the scip headers")
unset(SCIP_INCLUDE_DIR CACHE)

if (SOPLEX_DYN_LINK)
    unset(SOPLEX_LIBRARY CACHE)
endif()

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

if (SOPLEX_DYN_LINK)
    find_library(SOPLEX_LIBRARY soplex
        HINTS ${SCIP_ROOT_DIR}/lib64
              ${SCIP_ROOT_DIR}/lib
    )
endif()
#message(STATUS "Soplex Library: ${SOPLEX_LIBRARY}")

find_library(Z_LIBRARY z
    HINTS ${SCIP_ROOT_DIR}/lib64
          ${SCIP_ROOT_DIR}/lib
)
#message(STATUS "Z Library: ${Z_LIBRARY}")
set(FIND_PACKAGE_HANDLES
    SCIP_LIBRARY
    SCIP_INCLUDE_DIR
    Z_LIBRARY
)

if (SOPLEX_DYN_LINK)
		SET(FIND_PACKAGE_HANDLES ${FIND_PACKAGE_HANDLES} ${SOPLEX_LIBRARY})
endif()

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(SCIP
        DEFAULT_MSG
        ${FIND_PACKAGE_HANDLES}
)

#message(STATUS "SCIP_FOUND: " ${SCIP_FOUND})

IF (SCIP_FOUND)
    message(STATUS "Found SCIP")
    set(USE_SCIP ON CACHE BOOL "Switching SCIP on")
    SET(SCIP_INCLUDE_DIRS ${SCIP_INCLUDE_DIR})
    SET(SCIP_LIBRARIES ${SCIP_LIBRARY} ${SCIP90_LIBRARY} ${Z_LIBRARY})
    if (SOPLEX_DYN_LINK)
				SET(SCIP_LIBRARIES ${SCIP_LIBRARIES} ${SOPLEX_LIBRARY})
    endif()
    IF (CMAKE_SYSTEM_NAME STREQUAL "Linux")
    ENDIF (CMAKE_SYSTEM_NAME STREQUAL "Linux")
ELSE()
    unset(USE_SCIP CACHE)
    message("SCIP was not found and is not used, if you want to use it, pass SCIP install directory by -DSCIP_ROOT_DIR=... or the individual lib and include directories by -DSCIP_LIBRARIES=... and -DSCIP_INCLUDE_DIRS=...  (Header: ${SCIP_INCLUDE_DIR}, Libraries: ${SCIP_LIBRARY} ${SOPLEX_LIBRARY} ${Z_LIBRARY})")
ENDIF (SCIP_FOUND)

mark_as_advanced(SCIP_INCLUDE_DIR SCIP_LIBRARY Z_LIBRARY)
