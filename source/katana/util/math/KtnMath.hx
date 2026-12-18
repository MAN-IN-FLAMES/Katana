package katana.util.math;

import katana.util.math.KtnPoint;

final class KtnMath {
	static public function minPoint2D(a:KtnPoint2D, b:KtnPoint2D):KtnPoint2D {
		var out:KtnPoint2D = new KtnPoint2D();
		out.x = Math.min(a.x, b.x);
		out.y = Math.min(a.y, b.y);
		return out;
	}

	static public function maxPoint2D(a:KtnPoint2D, b:KtnPoint2D):KtnPoint2D {
		var out:KtnPoint2D = new KtnPoint2D();
		out.x = Math.max(a.x, b.x);
		out.y = Math.max(a.y, b.y);
		return out;
	}

	static public function minPoint3D(a:KtnPoint2D, b:KtnPoint2D):KtnPoint2D {
		var out:KtnPoint2D = new KtnPoint2D();
		out.x = Math.min(a.x, b.x);
		out.y = Math.min(a.y, b.y);
		return out;
	}

	static public function maxPoint3D(a:KtnPoint3D, b:KtnPoint3D):KtnPoint3D {
		var out:KtnPoint3D = new KtnPoint3D();
		out.x = Math.max(a.x, b.x);
		out.y = Math.max(a.y, b.y);
		out.z = Math.max(a.z, b.z);
		return out;
	}

	/**
	 * Lerps from a to b using the given ratio.
	 * @param a Original value.
	 * @param b Target value.
	 * @param ratio Ratio used for the interpolation.
	 **/
	static public function lerp(a:Float, b:Float, ratio:Float):Float {
		return a + (b - a) * ratio;
	}

	/**
	 * Remaps a value to the range of another.
	 * @param value Original value.
	 * @param oldRange Range of your current value.
	 * @param newRange Range you want to remap to.
	 **/
	static public function remapToRange(value:Float, oldRange:KtnRange, newRange:KtnRange) {
		return newRange.min + (value - oldRange.min) * (newRange.max - newRange.min) / (oldRange.max - newRange.min);
	}
}