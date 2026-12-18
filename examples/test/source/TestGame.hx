package;

import katana.KtnGame;
import katana.util.math.KtnPoint.KtnPoint2D;

class TestGame extends KtnGame {
	private function windowAttributes():KtnWindowAttributes {
		return {
			title: "Katana Test Game",
			size: new KtnPoint2D(800, 600),
			resizable: true
		}
	}

	private function initialScene():TestScene {
		return new TestScene();
	}
}