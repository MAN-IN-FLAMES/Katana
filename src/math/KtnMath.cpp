// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include <Katana/KtnMath.hpp>

using namespace Katana;

struct KtnMath {
	public:
		static double lerp(double a, double b, double ratio) {
			return a + (b - a) * ratio;
		}

		static double remapToRange(float value, KtnRange oldRange, KtnRange newRange) {
			return newRange.min + (value - oldRange.min) * (newRange.max - newRange.min) / (oldRange.max - newRange.min);
		}
};