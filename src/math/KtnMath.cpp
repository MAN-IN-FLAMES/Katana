// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include <katana/math/KtnMath.hpp>

NS_KTN_BEGIN

double KtnMath::lerp(double a, double b, double ratio) {
    return a + (b - a) * ratio;
}

double KtnMath::remapToRange(float value, KtnRange oldRange, KtnRange newRange) {
    return newRange.nMin + (value - oldRange.nMin) * (newRange.nMax - newRange.nMin) / (oldRange.nMax - newRange.nMin);
}

NS_KTN_END