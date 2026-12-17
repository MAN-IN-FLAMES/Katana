package katana;

import katana.util.KtnMath;
import katana.util.KtnPoint.KtnPoint2D;
import lime.app.Application;

typedef KtnWindowAttributes = {
	var title:String;
	var size:KtnPoint2D;
	var ?frameRate:Float;
	var ?fullscreen:Bool;
	var ?minSize:KtnPoint2D;
	var ?maxSize:KtnPoint2D;
	var ?resizable:Bool;
	var ?borderless:Bool;
}

abstract class KtnGame {
	private var _app:Application;

	public function new() {
		_app = new Application();
		final winAttr:KtnWindowAttributes = __windowAttributes();
		
		_app.createWindow({
			title: winAttr.title,
			width: Std.int(winAttr.size.x),
			height: Std.int(winAttr.size.y),
			fullscreen: winAttr.fullscreen,
			resizable: winAttr.resizable,
			borderless: winAttr.borderless
		});

		_app.window.setMinSize(Std.int(winAttr.minSize.x), Std.int(winAttr.minSize.x));
		
		if (winAttr.maxSize != null)
			_app.window.setMaxSize(Std.int(winAttr.maxSize.x), Std.int(winAttr.maxSize.y));

		_app.onUpdate.add((dtms:Int) -> {
			update(dtms / 1000);
		});

		_app.onExit.add(exit);
	}

	public function run():Void {
		_app.exec();
	}

	private function update(dt:Float):Void {}
	private function exit(code:Int):Void {}

	abstract private function windowAttributes():KtnWindowAttributes;

	@:noCompletion
	private function __windowAttributes():KtnWindowAttributes {
		var out:KtnWindowAttributes = windowAttributes();
		static final SMALLEST_WINDOW_SIZE:KtnPoint2D = new KtnPoint2D(640, 480);
		
		if (out.title == null)
			out.title = "Unnamed Katana Game";

		out.size = KtnMath.max(SMALLEST_WINDOW_SIZE, out.size);

		if (out.frameRate != null)
			out.frameRate = Math.max(1, out.frameRate);
		else
			out.frameRate = 60;

		if (out.fullscreen == null)
			out.fullscreen = false;
		
		if (out.minSize != null)
			out.minSize = KtnMath.max(SMALLEST_WINDOW_SIZE, out.minSize);
		else
			out.minSize = KtnMath.max(SMALLEST_WINDOW_SIZE, new KtnPoint2D(out.size.x / 2, out.size.y / 2));

		if (out.maxSize != null)
			out.maxSize = KtnMath.max(out.size, out.maxSize);

		if (out.resizable == null)
			out.resizable = false;

		if (out.borderless == null)
			out.borderless = false;
	
		return out;
	}
}