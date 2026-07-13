# Header
#-----------------------------------------------------------------------#
SET(PROJ_NAME gre_core)
PROJECT(${PROJ_NAME})
MESSAGE(" + Adding module ${PROJ_NAME} ")				# In info

FIND_PACKAGE( PNG REQUIRED )

# Detect Wayland support
#-----------------------------------------------------------------------#
FIND_PACKAGE(PkgConfig QUIET)
IF(PKG_CONFIG_FOUND)
    PKG_CHECK_MODULES(WAYLAND wayland-client wayland-egl EGL QUIET)
    IF(WAYLAND_FOUND)
        MESSAGE(" - Wayland/EGL support detected")
        ADD_COMPILE_DEFINITIONS(HAVE_WAYLAND)
        INCLUDE_DIRECTORIES( ${WAYLAND_INCLUDE_DIRS} )
    ELSE()
        MESSAGE(" - Wayland/EGL not found, X11 fallback will be used")
    ENDIF()
ELSE()
    MESSAGE(" - pkg-config not found, Wayland detection skipped")
ENDIF()

# Include directories with headers
#-----------------------------------------------------------------------#
INCLUDE_DIRECTORIES( ${CMAKE_CURRENT_SOURCE_DIR}/include )		# This projects' includes
INCLUDE_DIRECTORIES( ${GLM_INCLUDE_DIR} )	# GLM
#INCLUDE_DIRECTORIES( ${${PROJ_MAIN_NAME}_DEPENDENCY_GLFW_DIR}/include )	# GLFW
INCLUDE_DIRECTORIES( ${PNG_INCLUDE_DIRS} )

# Source, macro to find all files. If you add more, regenerate project
#-----------------------------------------------------------------------#
FILE(GLOB ${PROJ_NAME}_SRC
    "src/*.cpp"
)
FILE(GLOB ${PROJ_NAME}_HEADERS
    "include/*.h"
    "include/*.hpp"
)

# Create Library
#-----------------------------------------------------------------------#
ADD_LIBRARY(${PROJ_NAME} ${${PROJ_MAIN_NAME}_LIB_TYPE} ${${PROJ_NAME}_HEADERS} ${${PROJ_NAME}_SRC} )

# Link libraries with Project
#-----------------------------------------------------------------------#
TARGET_LINK_LIBRARIES(${PROJ_NAME} ${PNG_LIBRARIES})

IF(WAYLAND_FOUND)
    TARGET_LINK_LIBRARIES(${PROJ_NAME} ${WAYLAND_LIBRARIES})
ENDIF()

# Install
#-----------------------------------------------------------------------#
INSTALL(TARGETS ${PROJ_NAME}
        DESTINATION "${${PROJ_MAIN_NAME}_PATH_INSTALL}/${PROJ_NAME}/lib"
        )
INSTALL(FILES ${${PROJ_NAME}_HEADERS}
        DESTINATION "${${PROJ_MAIN_NAME}_PATH_INSTALL}/${PROJ_NAME}/include"
        )

#PRINTBASICINFO(${PROJ_NAME})						# Macro cmake_tools to print, uncomment to add info
MESSAGE(" - Module ${PROJ_NAME} added!")					# Out info
