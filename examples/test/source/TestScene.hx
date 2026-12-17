package;

import katana.KtnScene;
import katana.objects.KtnObject;

class TestScene extends KtnScene {
	override public function new() {
		super();

		Sys.println("TestScene.new");
		
		for (i in 0...10) {
			Sys.println('TestScene.new for loop at ${i}');
			var obj:KtnObject = new KtnObject();
			this.addObject(obj);
		}
	}

	override public function update(dt:Float) {
		Sys.println('Hello from TestScene | recursive child count: ${this.root.recursiveChildCount()}');
		super.update(dt);
	}
}