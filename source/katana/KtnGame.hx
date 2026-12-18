package katana;

import katana.graphics.KtnGL;
import katana.util.math.KtnMath;
import katana.util.math.KtnPoint.KtnPoint2D;
import lime.app.Application;
import lime.graphics.RenderContext;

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
	@:noCompletion
	private var __app:Application;

	@:noCompletion
	private var __scene:KtnScene;

	public function new() {
		__app = new Application();
		final winAttr:KtnWindowAttributes = __windowAttributes();
		
		__app.createWindow({
			title: winAttr.title,
			width: Std.int(winAttr.size.x),
			height: Std.int(winAttr.size.y),
			fullscreen: winAttr.fullscreen,
			resizable: winAttr.resizable,
			borderless: winAttr.borderless
		});

		KtnGL.__init();
		
		__app.window.setMinSize(Std.int(winAttr.minSize.x), Std.int(winAttr.minSize.y));
		if (winAttr.maxSize != null) __app.window.setMaxSize(Std.int(winAttr.maxSize.x), Std.int(winAttr.maxSize.y));
		
		__app.onUpdate.add((dtms:Int) -> {
			update(dtms / 1000);
		});

		__app.window.onRender.add((_:RenderContext) -> {
			draw();
		});
		
		__app.onExit.add(exit);
		__scene = initialScene();
	}

	public function run():Void {
		__app.exec();
	}

	private function update(dt:Float):Void {
		__scene.update(dt);
	}

	private function draw():Void {
		KtnGL.__draw();
		__scene.draw();
	}

	private function exit(code:Int):Void {
		__scene.destroy();
		KtnGL.__shutdown();
	}

	abstract private function windowAttributes():KtnWindowAttributes;
	abstract private function initialScene():KtnScene;

	@:noCompletion
	private final function __windowAttributes():KtnWindowAttributes {
		var out:KtnWindowAttributes = windowAttributes();
		static final SMALLEST_WINDOW_SIZE:KtnPoint2D = new KtnPoint2D(640, 480);
		
		if (out.title == null) out.title = "Unnamed Katana Game";

		out.size = KtnMath.maxPoint2D(SMALLEST_WINDOW_SIZE, out.size);

		if (out.frameRate != null) out.frameRate = Math.max(1, out.frameRate);
		else out.frameRate = 60;

		if (out.fullscreen == null) out.fullscreen = false;
		
		if (out.minSize != null) out.minSize = KtnMath.maxPoint2D(SMALLEST_WINDOW_SIZE, out.minSize);
		else out.minSize = SMALLEST_WINDOW_SIZE.clone();

		if (out.maxSize != null) out.maxSize = KtnMath.maxPoint2D(out.size, out.maxSize);
		if (out.resizable == null) out.resizable = false;
		if (out.borderless == null) out.borderless = false;
	
		return out;
	}
}