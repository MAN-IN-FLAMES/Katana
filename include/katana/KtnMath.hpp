// Copyright (c) 2026 MAN IN FLAMES (https://github.com/MAN-IN-FLAMES)
// SPDX-License-Identifier: MIT NON-AI License

namespace Katana {
	class KtnRange {
		public:
			KtnRange(double min, double max);

			double min;
			double max;

			double clamp(double value);
			double wrap(double value);

			KtnRange clone();
	};

	struct KtnMath {
		public:
			static double lerp(double a, double b, double ratio);
			static double remapToRange(float value, KtnRange oldRange, KtnRange newRange);
	};
}