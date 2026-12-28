// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#ifndef __KTN_RANGE_HPP__
#define __KTN_RANGE_HPP__

#include <katana/KtnMacros.hpp>

NS_KTN_BEGIN

// todo: maybe make this a generic class that accepts any arithmetic type other than double -silver
class KTN_EXPORT KtnRange {
  public:
    KtnRange();
    KtnRange(double min, double max);

    double clamp(double value);
    double wrap(double value);

    double nMin{};
    double nMax{};
};

NS_KTN_END

#endif // __KTN_RANGE_HPP__