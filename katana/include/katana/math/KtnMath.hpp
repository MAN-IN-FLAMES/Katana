// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#ifndef __KTN_MATH_HPP__
#define __KTN_MATH_HPP__

#include <katana/KtnMacros.hpp>
#include <katana/math/KtnRange.hpp>

NS_KTN_BEGIN

struct KTN_EXPORT KtnMath {
  public:
    // disable creating an instance of this class since all functions within are static
    KtnMath() = delete;

    static double lerp(double dA, double dB, double dRatio);
    static double remapToRange(float fVal, KtnRange aOldRange, KtnRange aNewRange);
};

NS_KTN_END

#endif // __KTN_MATH_HPP__