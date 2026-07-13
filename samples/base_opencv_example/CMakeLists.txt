# Header
#-----------------------------------------------------------------------#
SET(PROJ_NAME BaseOpencvSample)
PROJECT(${PROJ_NAME})
MESSAGE(" + Adding module ${PROJ_NAME} ")				# In info

FIND_PACKAGE( GLFW REQUIRED )
FIND_PACKAGE( X11 REQUIRED )
FIND_PACKAGE( OpenCV REQUIRED )

# Include directories with headers
#-----------------------------------------------------------------------#
INCLUDE_DIRECTORIES( ${OpenCV_INCLUDE_DIRS} )

# Locate the main files of each sample.
#-----------------------------------------------------------------------#
SET( SRC main.cpp )

# Create Library
#-----------------------------------------------------------------------#
ADD_DEFINITIONS(-DASSET_DIRECTORY="${CMAKE_SOURCE_DIR}/samples/BasicSceneManipulation/assets/" )

ADD_EXECUTABLE( ${PROJ_NAME} ${SRC} )
TARGET_LINK_LIBRARIES( ${PROJ_NAME} ${OpenCV_LIBS} )

#PRINTBASICINFO(${PROJ_NAME})						# Macro cmake_tools to print, uncomment to add info
MESSAGE(" - Samples ${PROJ_NAME} done!")					# Out info
