package;

import lime.app.Application;
import openfl.display.NativeWindow;
import openfl.display.Sprite;
import openfl.events.Event;
import util.KtnContext;
import util.KtnGame;
import util.KtnPoint.KtnPoint2D;

class Main extends Sprite {
	public function new() {
		super();

		var game:KtnGame = new KtnGame();
		addChild(game);
	}
}