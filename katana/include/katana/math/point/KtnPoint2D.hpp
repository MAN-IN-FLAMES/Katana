// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#ifndef __KTN_POINT_2D_HPP__
#define __KTN_POINT_2D_HPP__

#include <katana/KtnMacros.hpp>

NS_KTN_BEGIN

struct KtnPoint3D;

struct KTN_EXPORT KtnPoint2D {
  public:
    KtnPoint2D(double x, double y);

    double x{};
    double y{};

    KtnPoint3D make3D();
};

NS_KTN_END

#endif