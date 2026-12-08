####
# fprime_install.cmake:
#
# Wrapper script invoked by POST_BUILD commands to install build artifacts.
# Defaults DESTDIR to FPRIME_INSTALL_DEST (passed via -D) when the user
# has not set DESTDIR in the environment. Sets CMAKE_INSTALL_PREFIX to the
# root directory so that DESTDIR alone controls the final install location.
# The prefix is spelled "/." rather than "/": every generated
# cmake_install.cmake strips one trailing slash from CMAKE_INSTALL_PREFIX,
# which would leave it empty, and a rule such as
# `install(FILES ... DESTINATION .)` (hashes.txt) is generated as
# `file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}" ...)`, which then fails
# with "file INSTALL given no DESTINATION".
#
# Expected -D arguments:
#   FPRIME_INSTALL_DEST - default install directory (from configure step)
#   FPRIME_BUILD_DIR    - path to the CMake binary directory
#   CMAKE_INSTALL_COMPONENT - install component to process
####
if(NOT DEFINED ENV{DESTDIR})
    set(ENV{DESTDIR} "${FPRIME_INSTALL_DEST}")
endif()
set(CMAKE_INSTALL_PREFIX "/.")
include("${FPRIME_BUILD_DIR}/cmake_install.cmake")
