package;

import katana.KtnGame;
import katana.util.KtnPoint.KtnPoint2D;

class TestGame extends KtnGame {
	override private function update(dt:Float) {
		super.update(dt);
		Sys.println('dt: ${dt}');
	}

	private function windowAttributes():KtnWindowAttributes {
		return {
			title: "Katana Test Game",
			size: new KtnPoint2D(800, 600),
			resizable: true
		}
	}
}