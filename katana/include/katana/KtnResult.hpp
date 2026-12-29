// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#ifndef __KTN_RESULT_HPP__
#define __KTN_RESULT_HPP__

#include <katana/KtnMacros.hpp>

#include <cstdint>

NS_KTN_BEGIN

// Why? Also too generic of a name!
enum class KtnResult : uint32_t {
    KTN_OK,
    KTN_PARTIAL_OK,
    KTN_SDL_FAILED_INIT,
    KTN_GL_FAILED_ATTRIBUTE,
    KTN_NO_APP_INSTANCE,
    KTN_FAIL_CREATE_WINDOW,
    KTN_FAIL_CREATE_GL_CTX,
    KTN_FAIL_DESTROY_GL_CTX,
    KTN_FAIL_GLAD_LOADER
};

NS_KTN_END

#endif // __KTN_RESULT_HPP__