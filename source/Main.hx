package;

import lime.app.Application;
import openfl.display.NativeWindow;
import openfl.display.Sprite;
import openfl.events.Event;
import util.KtnContext;
import util.KtnPoint.KtnPoint2D;

class Main extends Sprite {
	public function new() {
		super();

		KtnContext.stage = stage;
		KtnContext.setRenderSize(1280, 720);

		stage.addEventListener(Event.ENTER_FRAME, update);
	}

	private function update(event:Event):Void {}
}