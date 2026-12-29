// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include <katana/math/KtnMath.hpp>

NS_KTN_BEGIN

double KtnMath::lerp(double dA, double dB, double dRatio) {
    return dA + (dB - dA) * dRatio;
}

double KtnMath::remapToRange(float fVal, KtnRange aOldRange, KtnRange aNewRange) {
    return aNewRange.dMin + (fVal - aOldRange.dMin) * (aNewRange.dMax - aNewRange.dMin) / (aOldRange.dMax - aNewRange.dMin);
}

NS_KTN_END