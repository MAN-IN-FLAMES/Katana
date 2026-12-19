package;

import lime.app.Application;
import katana.KtnGame;

class Main extends KtnGame {
	override public function new() {
		super();
		
		setScene(new TestScene());
	}
}