package katana.util.math.geometry;

import katana.util.math.KtnPoint.KtnPoint2D;
import lime.math.Rectangle;

// Do full implementation later.
class KtnRectangle extends Rectangle {
	public var sizeAsPoint(get, never):KtnPoint2D;
	private function get_sizeAsPoint():KtnPoint2D
		return new KtnPoint2D(width, height);

	override public function clone():KtnRectangle {
		return new KtnRectangle(x, y, width, height);
	}
}