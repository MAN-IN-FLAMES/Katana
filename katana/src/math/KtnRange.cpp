// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include <katana/math/KtnRange.hpp>

#include <algorithm>
#include <cmath>

NS_KTN_BEGIN

KtnRange::KtnRange(double dMin, double dMax)
    : dMin(dMin)
    , dMax(dMax) {}

double KtnRange::clamp(double dVal) {
    return (std::min(dMax, std::max(dMin, dVal)));
}

double KtnRange::wrap(double dVal) {
    double const kdRange = dMax - dMin + 1;
    return fmod((fmod(dVal - dMin, kdRange) + kdRange), kdRange + dMin);
}

NS_KTN_END