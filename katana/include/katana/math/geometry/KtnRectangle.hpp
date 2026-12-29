// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#ifndef __KTN_RECTANGLE_HPP__
#define __KTN_RECTANGLE_HPP__

#include <katana/KtnMacros.hpp>

NS_KTN_BEGIN

class KTN_EXPORT KtnRectangle {
  public:
    KtnRectangle(float width, float height, float x, float y);

    float width{};
    float height{};

    float x{};
    float y{};

    float top();
    float bottom();

    float left();
    float right();
};

NS_KTN_END

#endif