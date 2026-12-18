package;

import katana.KtnScene;
import katana.objects.KtnObject;

class TestScene extends KtnScene {
	public function new() {
		super();
		
		for (i in 0...10) {
			var obj:KtnObject = new KtnObject();

			for (i in 0...10) {
				var child:KtnObject = new KtnObject();
				obj.addChild(child);
			}

			this.addObject(obj);
		}

		trace('Hello from TestScene | child count: ${this.root.recursiveChildCount()}');
	}
}