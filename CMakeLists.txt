cmake_minimum_required (VERSION 3.3.2)

project (ScaLP)

set(CMAKE_MACOSX_RPATH 1)

if (LINUX)
    set(CMAKE_INSTALL_RPATH_USE_LINK_PATH ON)
endif()

# Syntax errors are fatal
cmake_policy(SET CMP0010 NEW)

##################
# Compiler Flags #
##################
set(CMAKE_CXX_FLAGS                 "${CMAKE_CXX_FLAGS} -std=c++14 -DIL_STD -m64 -Wall ") # -Werror")
set(CMAKE_CXX_FLAGS_DEBUG           "${CMAKE_CXX_FLAGS_DEBUG} -Og -ggdb")
set(CMAKE_CXX_FLAGS_RELEASE         "${CMAKE_CXX_FLAGS_RELEASE} -DNDEBUG -O3 -flto")
set(CMAKE_INCLUDE_SYSTEM_FLAG_CXX   "-isystem ")
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY  "${CMAKE_CURRENT_SOURCE_DIR}/build")

############################
# Additional CMake Modules #
############################
set(CMAKE_MODULE_PATH ${PROJECT_SOURCE_DIR}/CMakeExtensions/)

##################
# Linker Options #
##################
set(LINKER_OPTIONS                  -flto -Wl,--no-as-needed)

################
# User Options #
################
option(BUILD_SHARED_LIBRARIES "Build as shared libraries" ON)
option(BUILD_TESTS "Build tests" OFF)
option(BUILD_SCALP_EXECUTABLE "Build the scalp executable (no functionality yet)" ON)
option(OLD_CXX_ABI "Build with an old C++-abi (activate if you get undefined references with '__cxx11')" OFF)
option(EXPERIMENTAL_PARSER "Build with a experimental lp-parser" OFF)
option(SOPLEX_DYN_LINK "Linking Soplex separately from SCIP" ON)

#set(CPLEX_LIBRARIES "" CACHE STRING "the paths to the cplex libraries")
#set(CPLEX_INCLUDE_DIRS "" CACHE STRING "the paths to the cplex headers")
#set(GUROBI_LIBRARIES "" CACHE STRING "the paths to the gurobi libraries")
#set(GUROBI_INCLUDE_DIRS "" CACHE STRING "the paths to the gurobi headers")

###############################
# Check if c++11 is supported #
###############################
include(CheckCXXCompilerFlag)
CHECK_CXX_COMPILER_FLAG("-std=c++11" COMPILER_SUPPORTS_CXX11)
if(COMPILER_SUPPORTS_CXX11)
  set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -std=c++11")
else()
  message(FATAL_ERROR,"The compiler ${CMAKE_CXX_COMPILER} has no C++11 support.")
endif()

#################
# Find Packages #
#################
find_package(Gurobi)
find_package(CPLEX)
find_package(SCIP)
find_package(LPSolve)

###############################
# Project Include Directories #
###############################
include_directories ("${PROJECT_SOURCE_DIR}/src")

###################
# Execute Options #
###################
# Deactivate C++11-abi?
if(OLD_CXX_ABI) 
  add_definitions(-D_GLIBCXX_USE_CXX11_ABI=0)
endif()

# Shared Libraries
if(BUILD_SHARED_LIBRARIES)
  set(LIBRARY_TYPE SHARED)
else()
  set(LIBRARY_TYPE STATIC)
endif()

# Experimental Parser
if(EXPERIMENTAL_PARSER)
  set(PARSER_SOURCES "src/parse.cpp")
else()
  unset(PARSER_SOURCES)
endif()

############################
# Headers for Main Library #
############################
set(ScaLP_HEADERS
  src/ScaLP/Constraint.h
  src/ScaLP/Exception.h
  src/ScaLP/Objective.h
  src/ScaLP/Result.h
  src/ScaLP/Solver.h
  src/ScaLP/SolverBackend.h
  src/ScaLP/Term.h
  src/ScaLP/Variable.h
  src/ScaLP/SolverBackend/SolverDynamic.h
  src/ScaLP/Utility.h
  )

############################
# Sources for Main Library #
############################
add_library(ScaLP ${LIBRARY_TYPE}
  src/ScaLP/Constraint.cpp
  src/ScaLP/ResultCache.cpp
  src/ScaLP/Exception.cpp
  src/ScaLP/Objective.cpp
  src/ScaLP/Result.cpp
  src/ScaLP/Solver.cpp
  src/ScaLP/SolverBackend.cpp
  src/ScaLP/Term.cpp
  src/ScaLP/Variable.cpp
  src/ScaLP/SolverBackend/SolverDynamic.cpp
  ${PARSER_SOURCES}
)

if (LINUX)
    set_target_properties(ScaLP PROPERTIES INSTALL_RPATH ${CMAKE_INSTALL_PREFIX}/lib)
endif()

#####################
# Backend-Libraries #
#####################
# Gurobi
if(USE_GUROBI)
  add_library(ScaLP-Gurobi ${LIBRARY_TYPE} src/ScaLP/SolverBackend/SolverGurobi.cpp)
  include_directories(ScaLP-Gurobi PUBLIC ${GUROBI_INCLUDE_DIRS})
  target_link_libraries(ScaLP-Gurobi ${GUROBI_LIBRARIES} ScaLP)
  list(APPEND BACKEND_TARGETS ScaLP-Gurobi)
  list(APPEND BACKEND_HEADERS src/ScaLP/SolverBackend/SolverGurobi.h)
endif(USE_GUROBI)

# CPLEX
if(USE_CPLEX)
  add_library(ScaLP-CPLEX ${LIBRARY_TYPE} src/ScaLP/SolverBackend/SolverCPLEX.cpp)
  include_directories(ScaLP-CPLEX PUBLIC ${CPLEX_INCLUDE_DIRS})
  target_link_libraries(ScaLP-CPLEX ${CPLEX_LIBRARIES} ScaLP)
  list(APPEND BACKEND_TARGETS ScaLP-CPLEX)
  list(APPEND BACKEND_HEADERS src/ScaLP/SolverBackend/SolverCPLEX.h)
endif(USE_CPLEX)

# SCIP
if(USE_SCIP)
  add_library(ScaLP-SCIP ${LIBRARY_TYPE} src/ScaLP/SolverBackend/SolverSCIP.cpp)
  include_directories(ScaLP-SCIP PUBLIC ${SCIP_INCLUDE_DIRS})
  target_link_libraries(ScaLP-SCIP ${SCIP_LIBRARIES} ScaLP)
  list(APPEND BACKEND_TARGETS ScaLP-SCIP)
  list(APPEND BACKEND_HEADERS src/ScaLP/SolverBackend/SolverSCIP.h)
endif()

# LPSolve
if(USE_LPSOLVE)
  add_library(ScaLP-LPSolve ${LIBRARY_TYPE} src/ScaLP/SolverBackend/SolverLPSolve.cpp)
  include_directories(ScaLP-LPSolve PUBLIC ${LPSOLVE_INCLUDE_DIRS})
  target_link_libraries(ScaLP-LPSolve ${LPSOLVE_LIBRARIES} ScaLP)
  list(APPEND BACKEND_TARGETS ScaLP-LPSolve)
  list(APPEND BACKEND_HEADERS src/ScaLP/SolverBackend/SolverLPSolve.h)
endif()

list(APPEND BACKEND_HEADERS src/ScaLP/SolverBackend/SolverDynamic.h)

target_link_libraries(ScaLP dl)

##########
# Parser #
##########
if (EXPERIMENTAL_PARSER)
  target_compile_definitions(ScaLP PRIVATE "LP_PARSER")
  if (BUILD_SCALP_EXECUTABLE)
    target_compile_definitions(ScaLPBinary PRIVATE "LP_PARSER")
  endif ()
endif ()

if(BUILD_SCALP_EXECUTABLE)
  add_executable(ScaLPBinary src/main.cpp )
  target_link_libraries(ScaLPBinary ScaLP)
  set_target_properties(ScaLPBinary PROPERTIES INSTALL_RPATH "$ORIGIN;$ORIGIN/../lib")
  set_target_properties(ScaLPBinary PROPERTIES OUTPUT_NAME "scalp")
  set(EXECUTABLE_TARGET ScaLPBinary)
else()
  unset(EXECUTABLE_TARGET)
endif()

if(BUILD_TESTS)
  enable_testing()
  add_subdirectory(src/tests)
endif()

install (TARGETS ScaLP ${BACKEND_TARGETS} ${EXECUTABLE_TARGET}
  RUNTIME DESTINATION bin
  LIBRARY DESTINATION lib
  ARCHIVE DESTINATION lib)
install (FILES ${ScaLP_HEADERS} ${BACKEND_HEADERS}
  DESTINATION include/ScaLP)
