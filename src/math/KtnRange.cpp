// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include <katana/math/KtnMath.hpp>

#include <algorithm>
#include <cmath>

NS_KTN_BEGIN

KtnRange::KtnRange(double min, double max) {
    this->nMin = min;
    this->nMax = max;
}

double KtnRange::clamp(double value) {
    return (std::min(nMax, std::max(nMin, value)));
}

double KtnRange::wrap(double value) {
    double const range = nMax - nMin + 1;
    return fmod((fmod(value - nMin, range) + range), range + nMin);
}

NS_KTN_END