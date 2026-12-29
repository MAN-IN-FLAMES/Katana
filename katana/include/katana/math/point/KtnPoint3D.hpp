// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#ifndef __KTN_POINT_3D_HPP__
#define __KTN_POINT_3D_HPP__

#include <katana/KtnMacros.hpp>

NS_KTN_BEGIN

struct KtnPoint2D;

struct KTN_EXPORT KtnPoint3D {
  public:
    KtnPoint3D(double x, double y, double z);

    double x{};
    double y{};
    double z{};

    KtnPoint2D make2D();
};

NS_KTN_END

#endif