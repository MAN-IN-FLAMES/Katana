package katana.objects.components.collider;

import katana.objects.components.KtnComponent.KtnComponentArgs;
import katana.util.KtnColor;
import katana.util.math.KtnPoint.KtnPoint2D;
import katana.util.math.geometry.KtnRectangle;

final class KtnHitbox2DArgs {
	public var rect:KtnRectangle;
	private function new() {}
	public static function supply(rect:KtnRectangle) {
		var out:KtnHitbox2DArgs = new KtnHitbox2DArgs();
		out.rect = rect;
		return out;
	}
}

/**
 * 2D Hitbox component.
 * 
 * Automatically adds the `KtnVisibility` component to your object.
 */
class KtnHitbox2D extends KtnComponent {
	public var rectangle(get, never):KtnRectangle;
	public var renderOutlineColor:KtnColor = KtnColor.RED;
	public var x(get, set):Float;
	public var y(get, set):Float;
	public var width(get, set):Float;
	public var height(get, set):Float;
	
	@:noCompletion private var __rectangle:KtnRectangle;
	@:noCompletion private var __lastSafePosition:KtnPoint2D;
	@:noCompletion private var __visibility:KtnVisibility;

	override private function init(?args:KtnComponentArgs):Bool {
		final hb2dArgs:KtnHitbox2DArgs = Std.downcast(args, KtnHitbox2DArgs);
		if (hb2dArgs == null) return false;
		
		__rectangle = hb2dArgs.rect;
		__lastSafePosition = new KtnPoint2D(hb2dArgs.rect.x, hb2dArgs.rect.y);
		__visibility = this.obj.addComponent(KtnVisibility);
		
		return true;
	}

	override private function draw() {
		/* check for visibility every draw call */
		if (!__visibility.value) return;
		
		/* render below here */
		/* also i dont understand why a hitbox would be rendering */
		/* if this was a mistake, get rid of draw and dont bother adding and checking for the visibility component */
	}

	public function isOverlapping(hitbox:KtnHitbox2D):Bool
		return __checkOverlapSides(hitbox) || __checkOverlapTops(hitbox);

	@:noCompletion
	private function __checkOverlapSides(hitbox:KtnHitbox2D):Bool
		return (this.x + this.width >= hitbox.x && this.x <= hitbox.x + hitbox.width);

	@:noCompletion
	private function __checkOverlapTops(hitbox:KtnHitbox2D):Bool
		return (this.y + this.height >= hitbox.y && this.y <= hitbox.y + hitbox.height);

	@:noCompletion
	private function get_rectangle():KtnRectangle
		return __rectangle.clone();
	
	@:noCompletion
	private function get_x():Float
		return __rectangle.x;

	@:noCompletion
	private function set_x(value:Float):Float
		return __rectangle.x = value;

	@:noCompletion
	private function get_y():Float
		return __rectangle.y;
	
	@:noCompletion
	private function set_y(value:Float):Float
		return __rectangle.y = value;

	@:noCompletion
	private function get_width():Float
		return __rectangle.width;

	@:noCompletion
	private function set_width(value:Float):Float
		return __rectangle.width = value;

	@:noCompletion
	private function get_height():Float
		return __rectangle.height;

	@:noCompletion
	private function set_height(value:Float):Float
		return __rectangle.height = value;
}