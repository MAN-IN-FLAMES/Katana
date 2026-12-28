// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include <katana/math/KtnMath.hpp>

NS_KTN_BEGIN

double KtnMath::lerp(double dA, double dB, double dRatio) {
    return dA + (dB - dA) * dRatio;
}

double KtnMath::remapToRange(float fVal, KtnRange oldRange, KtnRange newRange) {
    return newRange.dMin + (fVal - oldRange.dMin) * (newRange.dMax - newRange.dMin) / (oldRange.dMax - newRange.dMin);
}

NS_KTN_END