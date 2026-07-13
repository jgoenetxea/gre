# Install script for directory: /home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/samples/shaderLab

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
  if(EXISTS "$ENV{DESTDIR}/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/sample-shaderLab/lib/sample-shaderLab" AND
     NOT IS_SYMLINK "$ENV{DESTDIR}/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/sample-shaderLab/lib/sample-shaderLab")
    file(RPATH_CHECK
         FILE "$ENV{DESTDIR}/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/sample-shaderLab/lib/sample-shaderLab"
         RPATH "")
  endif()
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/sample-shaderLab/lib/sample-shaderLab")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/sample-shaderLab/lib" TYPE EXECUTABLE FILES "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/bin/sample-shaderLab")
  if(EXISTS "$ENV{DESTDIR}/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/sample-shaderLab/lib/sample-shaderLab" AND
     NOT IS_SYMLINK "$ENV{DESTDIR}/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/sample-shaderLab/lib/sample-shaderLab")
    if(CMAKE_INSTALL_DO_STRIP)
      execute_process(COMMAND "/usr/bin/strip" "$ENV{DESTDIR}/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/sample-shaderLab/lib/sample-shaderLab")
    endif()
  endif()
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  include("/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/samples/shaderLab/CMakeFiles/sample-shaderLab.dir/install-cxx-module-bmi-Release.cmake" OPTIONAL)
endif()

if(CMAKE_INSTALL_COMPONENT STREQUAL "Unspecified" OR NOT CMAKE_INSTALL_COMPONENT)
  list(APPEND CMAKE_ABSOLUTE_DESTINATION_FILES
   "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/sample-shaderLab/include/codeeditor.h;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/sample-shaderLab/include/glView.h;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/sample-shaderLab/include/highlighter.h;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/sample-shaderLab/include/mainwindow.h;/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/sample-shaderLab/include/testGlView.h")
  if(CMAKE_WARN_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(WARNING "ABSOLUTE path INSTALL DESTINATION : ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  if(CMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION)
    message(FATAL_ERROR "ABSOLUTE path INSTALL DESTINATION forbidden (by caller): ${CMAKE_ABSOLUTE_DESTINATION_FILES}")
  endif()
  file(INSTALL DESTINATION "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/install/Labirinth/sample-shaderLab/include" TYPE FILE FILES
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/samples/shaderLab/include/codeeditor.h"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/samples/shaderLab/include/glView.h"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/samples/shaderLab/include/highlighter.h"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/samples/shaderLab/include/mainwindow.h"
    "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/samples/shaderLab/include/testGlView.h"
    )
endif()

string(REPLACE ";" "\n" CMAKE_INSTALL_MANIFEST_CONTENT
       "${CMAKE_INSTALL_MANIFEST_FILES}")
if(CMAKE_INSTALL_LOCAL_ONLY)
  file(WRITE "/home/goe/arkoia/Workspace/copilot-worktrees/gre/jgoenetxea-didactic-chainsaw/build/samples/shaderLab/install_local_manifest.txt"
     "${CMAKE_INSTALL_MANIFEST_CONTENT}")
endif()
