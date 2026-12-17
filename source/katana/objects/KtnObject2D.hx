package katana.objects;

import katana.util.KtnPoint.KtnPoint2D;
import openfl.geom.Rectangle;

class KtnObject2D extends KtnBasic {
	public var width(get, set):Float;
	public var height(get, set):Float;

	private var _size:KtnPoint2D;
	private var _anchor:KtnPoint2D;
	private var _hitbox:Rectangle;
	
	override public function new(width:Float, height:Float) {
		_size = new KtnPoint2D(width, height);
		_anchor = new KtnPoint2D(0, 0);

		super();
	}

	override public function draw():Void {}
	override public function update(deltaTime:Float):Void {}

	override function destroy():Void {
		_size = null;
		_anchor = null;
		_hitbox = null;
	}

	private function regenHitbox():Void {
		_hitbox = new Rectangle(
			_anchor.x, _anchor.y, 
			_size.x, _size.y
		);
	}

	function set_width(value:Float):Float {
		_size.x = value;
		regenHitbox();

		return _size.x;
	}

	function get_width():Float {
		return _size.x;
	}

	function set_height(value:Float):Float {
		_size.y = value;
		regenHitbox();

		return _size.y;
	}

	function get_height():Float {
		return _size.y;
	}
}