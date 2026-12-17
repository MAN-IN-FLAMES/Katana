package katana.util;

import katana.util.KtnPoint.KtnPoint2D;

final class KtnMath {
	static public function min(a:KtnPoint2D, b:KtnPoint2D):KtnPoint2D {
		var out:KtnPoint2D = new KtnPoint2D();
		out.x = Math.min(a.x, b.x);
		out.y = Math.min(a.y, b.y);
		return out;
	}

	static public function max(a:KtnPoint2D, b:KtnPoint2D):KtnPoint2D {
		var out:KtnPoint2D = new KtnPoint2D();
		out.x = Math.max(a.x, b.x);
		out.y = Math.max(a.y, b.y);
		return out;
	}
}