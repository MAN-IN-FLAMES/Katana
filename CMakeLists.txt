# Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
# SPDX-License-Identifier: MIT NON-AI License

cmake_minimum_required(VERSION 3.31...4.5)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

project(KatanaProj VERSION 1.0 LANGUAGES C CXX)

option(KTN_BUILD_TEST "Build Katana Test application" OFF)

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/katana/bin)

add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/katana)

if(KTN_BUILD_TEST)
  add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/examples/test)
endif()