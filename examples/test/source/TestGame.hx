package;

import katana.KtnGame;
import katana.KtnScene;
import katana.util.KtnPoint.KtnPoint2D;

class TestGame extends KtnGame {
	override private function update(dt:Float) {
		Sys.println('Hello from TestGame | dt: ${dt}');
		super.update(dt);
	}

	private function windowAttributes():KtnWindowAttributes {
		return {
			title: "Katana Test Game",
			size: new KtnPoint2D(800, 600),
			resizable: true
		}
	}

	private function initialScene():KtnScene {
		return new TestScene();
	}
}