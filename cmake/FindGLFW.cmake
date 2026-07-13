# Search for the include file...
FIND_PATH(GLFW_INCLUDE_DIRS
  NAMES glfw3.h
  HINTS
    $ENV{GLFW_ROOT}
  PATH_SUFFIXES include GLFW
  PATHS
    /usr/include
    /usr/local/include
    /usr/include/GLFW
    ${GLFW_ROOT_DIR}/include
)

# Search for the library...
FIND_LIBRARY(GLFW_LIBRARIES
  NAMES glfw glfw3
  HINTS
    $ENV{GLFW_ROOT}
  PATH_SUFFIXES lib
  PATHS
    /usr/lib
    /usr/local/lib
    ${GLFW_ROOT_DIR}/lib
)

SET(GLFW_FOUND 0)
IF(GLFW_LIBRARIES AND GLFW_INCLUDE_DIRS)
  SET(GLFW_FOUND 1)
  message(STATUS "GLFW found!")
ENDIF()
