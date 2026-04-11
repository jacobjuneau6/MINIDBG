# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file LICENSE.rst or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "/home/jacob/MINIDBG/CODE/debugprobe/build/_deps/picotool-src")
  file(MAKE_DIRECTORY "/home/jacob/MINIDBG/CODE/debugprobe/build/_deps/picotool-src")
endif()
file(MAKE_DIRECTORY
  "/home/jacob/MINIDBG/CODE/debugprobe/build/_deps/picotool-build"
  "/home/jacob/MINIDBG/CODE/debugprobe/build/_deps"
  "/home/jacob/MINIDBG/CODE/debugprobe/build/picotool/tmp"
  "/home/jacob/MINIDBG/CODE/debugprobe/build/picotool/src/picotoolBuild-stamp"
  "/home/jacob/MINIDBG/CODE/debugprobe/build/picotool/src"
  "/home/jacob/MINIDBG/CODE/debugprobe/build/picotool/src/picotoolBuild-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "/home/jacob/MINIDBG/CODE/debugprobe/build/picotool/src/picotoolBuild-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "/home/jacob/MINIDBG/CODE/debugprobe/build/picotool/src/picotoolBuild-stamp${cfgdir}") # cfgdir has leading slash
endif()
