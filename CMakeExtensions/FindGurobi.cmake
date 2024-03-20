# Find Gurobi
# This module finds the Gurobi solver

if(NOT GUROBI_ROOT_DIR)
    message(STATUS "Gurobi Root Dir not set by user, trying default: /opt/gurobi/gurobi810/linux64/")
    set(GUROBI_ROOT_DIR "/opt/gurobi/gurobi810/linux64/" CACHE PATH "Path to Gurobi-installation-directory")
endif()

# Finds out which Gurobi Version is linked:
string(REGEX MATCH "[0-9]+" GUROBI_VERSION "${GUROBI_ROOT_DIR}")
string(SUBSTRING ${GUROBI_VERSION} 0 2 GUROBI_VERSION_SHORT_1)
string(SUBSTRING ${GUROBI_VERSION} 0 3 GUROBI_VERSION_SHORT_2)

find_path(GUROBI_CPP_INCLUDE_DIR gurobi_c++.h
        HINTS ${GUROBI_ROOT_DIR}/include
        $ENV{GUROBI_HOME}
        )
#message(STATUS "Gurobi CPP Headers: ${GUROBI_CPP_INCLUDE_DIR}")

find_path(GUROBI_C_INCLUDE_DIR gurobi_c.h
        HINTS ${GUROBI_ROOT_DIR}
        $ENV{GUROBI_HOME}
        PATH_SUFFIXES include
        )
#message(STATUS "Gurobi C Headers: ${GUROBI_C_INCLUDE_DIR}")

find_library(GUROBI_CPP_LIBRARY gurobi_c++
        HINTS ${GUROBI_ROOT_DIR}
        $ENV{GUROBI_HOME}
        PATH_SUFFIXES lib
        )
#message(STATUS "Gurobi CPP Library: ${GUROBI_CPP_LIBRARY}")

find_library(GUROBI_C_LIBRARY
        NAMES gurobi${GUROBI_VERSION_SHORT_1} gurobi${GUROBI_VERSION_SHORT_2}
        HINTS ${GUROBI_ROOT_DIR}
        $ENV{GUROBI_HOME}
        PATH_SUFFIXES lib
        )
message(STATUS "libgurobi${GUROBI_VERSION_SHORT_2}.so")
message(STATUS "Gurobi C Library: ${GUROBI_C_LIBRARY}")

include(FindPackageHandleStandardArgs)
find_package_handle_standard_args(Gurobi
        DEFAULT_MSG
        GUROBI_CPP_LIBRARY GUROBI_C_LIBRARY
        GUROBI_CPP_INCLUDE_DIR GUROBI_C_INCLUDE_DIR)

IF (GUROBI_FOUND)
    message(STATUS "Found Gurobi version: ${GUROBI_VERSION_SHORT_2}")
    set(USE_GUROBI ON CACHE BOOL "Switching Gurobi on")
    SET(GUROBI_INCLUDE_DIRS ${GUROBI_CPP_INCLUDE_DIR} ${GUROBI_C_INCLUDE_DIR})
    SET(GUROBI_LIBRARIES ${GUROBI_CPP_LIBRARY} ${GUROBI_C_LIBRARY})
    IF (CMAKE_SYSTEM_NAME STREQUAL "Linux")

    ENDIF (CMAKE_SYSTEM_NAME STREQUAL "Linux")
ENDIF (GUROBI_FOUND)

mark_as_advanced(GUROBI_CPP_INCLUDE_DIR GUROBI_C_INCLUDE_DIR GUROBI_CPP_LIBRARY GUROBI_C_LIBRARY)