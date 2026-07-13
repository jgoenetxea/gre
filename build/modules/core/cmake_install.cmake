# Install script for directory: /home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "Release")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Install shared libraries without execute permission?
if(NOT DEFINED CMAKE_INSTALL_SO_NO_EXE)
  set(CMAKE_INSTALL_SO_NO_EXE "0")
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

# Set path to fallback-tool for dependency-resolution.
if(NOT DEFINED CMAKE_OBJDUMP)
  set(CMAKE_OBJDUMP "/usr/bin/objdump")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/lib/libgre_core.a")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/lib" TYPE STATIC_LIBRARY FILES "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/bin/libgre_core.a")
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  include("/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/modules/core/CMakeFiles/gre_core.dir/install-cxx-module-bmi-Release.cmake" OPTIONAL)
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/camera.hpp;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/logger.h;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/node.hpp;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/obj.hpp;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/objloader.hpp;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/orthoCamera.hpp;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/projectiveCamera.hpp;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/quaternion_utils.hpp;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/renderer.hpp;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/scene.hpp;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/shaderProgram.hpp;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/shapes.hpp;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/tangentspace.hpp;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/texture.hpp;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/timer.h;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/transformation.hpp;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include/vboindexer.hpp")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/gre_core/include" TYPE FILE FILES
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/camera.hpp"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/logger.h"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/node.hpp"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/obj.hpp"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/objloader.hpp"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/orthoCamera.hpp"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/projectiveCamera.hpp"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/quaternion_utils.hpp"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/renderer.hpp"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/scene.hpp"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/shaderProgram.hpp"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/shapes.hpp"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/tangentspace.hpp"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/texture.hpp"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/timer.h"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/transformation.hpp"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/modules/core/include/vboindexer.hpp"
    )
endif()

string(REPLACE ";" "\n" CMAKE_INSTALL_MANIFEST_CONTENT
       "${CMAKE_INSTALL_MANIFEST_FILES}")
if(CMAKE_INSTALL_LOCAL_ONLY)
  file(WRITE "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/modules/core/install_local_manifest.txt"
     "${CMAKE_INSTALL_MANIFEST_CONTENT}")
endif()
