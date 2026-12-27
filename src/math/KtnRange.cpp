// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

#include <algorithm>
#include <katana/KtnMath.hpp>

using namespace Katana;

class KtnRange {
	public:
		KtnRange(double min, double max) {
			this->min = min;
			this->max = max;
		}

		double min = 0;
		double max = 0;

		double clamp(double value) {
			return (std::min(max, std::max(min, value)));
		}

		double wrap(double value) {
			double range = max - min + 1;
			return fmod((fmod(value - min, range) + range), range + min);
		}

		KtnRange clone() {
			return KtnRange(min, max);
		}
};