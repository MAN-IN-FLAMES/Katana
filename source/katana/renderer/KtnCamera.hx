package katana.renderer;

// todo: refactor
// - silver

/*
import katana.objects.KtnBasic;
import katana.util.KtnPoint.KtnPoint2D;

// import openfl.geom.Rectangle;

class KtnCamera extends KtnBasic {
	public var width(get, set):Float;
	public var height(get, set):Float;

	private var _resolution:KtnPoint2D;
	private var _renderRect:Rectangle;
	private var _elements:Array<KtnBasic>;

	public function new(width:Int, height:Int, bgColor:Int):Void {
		_resolution = new KtnPoint2D(width, height);
		updateRect();

		super();
	}

	override public function draw():Void {
		// TODO: Learn how to do what I'm doing because I'm STUPID!!!
	}

	private function updateRect():Void {
		_renderRect = new Rectangle(0, 0, _resolution.x, _resolution.y);
	}

	function set_width(value:Float):Float {
		_resolution.x = value;
		return Std.int(_resolution.x);
	}

	function get_width():Float {
		return Std.int(_resolution.x);
	}

	function set_height(value:Float):Float {
		_resolution.y = value;
		return Std.int(_resolution.y);
	}

	function get_height():Float {
		return Std.int(_resolution.y);
	}
}
*/