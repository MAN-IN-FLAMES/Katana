package katana.objects.components.collider;

import katana.util.KtnColor;
import katana.util.KtnRef;
import katana.util.math.KtnPoint.KtnPoint2D;
import katana.util.math.geometry.KtnRectangle;
import lime.math.Rectangle;

// Just a prototype
class KtnHitbox2D extends KtnComponent {
	private var __rectangle:KtnRectangle;

	public var rectangle(get, never):KtnRectangle;
	private function get_rectangle():KtnRectangle
		return __rectangle.clone();

	public var x(get, set):Float;
	private function get_x():Float
		return __rectangle.x;
	private function set_x(value:Float):Float
		return __rectangle.x = value;

	public var y(get, set):Float;
	private function get_y():Float
		return __rectangle.y;
	private function set_y(value:Float):Float
		return __rectangle.y = value;

	public var width(get, set):Float;
	private function get_width():Float
		return __rectangle.width;
	private function set_width(value:Float):Float
		return __rectangle.width = value;

	public var height(get, set):Float;
	private function get_height():Float
		return __rectangle.height;
	private function set_height(value:Float):Float
		return __rectangle.height = value;

	private var _lastSafePosition:KtnPoint2D;

	public var renderHitbox:Bool = false;
	public var renderOutlineColor:KtnColor = KtnColor.RED;

	override public function new(x:Float, y:Float, width:Float, height:Float) {
		// super();
		__rectangle = new KtnRectangle(x, y, width, height);
		_lastSafePosition = new KtnPoint2D(x, y);
	}

	override private function draw() {
		super.draw();

		if (renderHitbox) {
			// Shit to render here.
		}
	}

	override private function update(dt:Float) {
		super.update(dt);
	}

	override private function destroy(?ref:KtnRef<KtnComponent>) {
		super.destroy(ref);
	}

	private function _checkOverlapSides(hitbox:KtnHitbox2D):Bool
		return (this.x + this.width >= hitbox.x && this.x <= hitbox.x + hitbox.width);
	private function _checkOverlapTops(hitbox:KtnHitbox2D):Bool
		return (this.y + this.height >= hitbox.y && this.y <= hitbox.y + hitbox.height);

	public function isOverlapping(hitbox:KtnHitbox2D):Bool {
		final overlappingSides:Bool = _checkOverlapSides(hitbox);
		final overlappingTops:Bool = _checkOverlapTops(hitbox);

		if (overlappingSides || overlappingTops)
			return true;

		return false;
	}
}