# Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
# SPDX-License-Identifier: MIT NON-AI License

if(WIN32)
  add_executable(KatanaTest WIN32)
else()
  add_executable(KatanaTest)
endif()

target_link_libraries(KatanaTest PRIVATE KatanaLib)

file(GLOB KTN_TEST_SRC CONFIGURE_DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/src/*.cpp)
target_sources(KatanaTest PRIVATE ${KTN_TEST_SRC})