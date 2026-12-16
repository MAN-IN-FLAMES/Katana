package util;

import openfl.display.DisplayObject;
import openfl.events.Event;

final class KtnGame extends DisplayObject {
	override public function new():Void {
		super();

		stage.addEventListener(Event.ENTER_FRAME, update);
	}

	private function update(event:Event):Void {
		
	}
}