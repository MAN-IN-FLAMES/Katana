package;

import katana.KtnScene;
import katana.objects.KtnObject;
import katana.util.KtnContext;

class TestScene extends KtnScene {
	public function new() {
		super();
		
		for (i in 0...10) {
			trace('TestScene.new for loop at ${i}');
			var obj:KtnObject = new KtnObject();
			this.addObject(obj);
		}

		trace('Hello from TestScene | recursive child count: ${this.root.recursiveChildCount()}');

		KtnWindow.setWindowSize(1280, 720);
		KtnWindow.centerWindow();
	}
}