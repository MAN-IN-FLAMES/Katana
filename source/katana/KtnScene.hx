package katana;

import katana.objects.KtnBasic;
import katana.objects.KtnObject;

@:allow(katana.KtnGame)
class KtnScene {
	public var root(get, never):KtnBasic;

	@:noCompletion
	private var __root:KtnBasic;

	public function new() {
		__root = new KtnBasic();
	}

	private function update(dt:Float):Void {
		__root.update(dt);
	}

	private function draw():Void {
		__root.draw();
	}

	private function destroy():Void {
		__root.recursiveDestroy();
	}

	public function addObject(obj:KtnObject):Bool {
		return __root.addChild(obj);
	}

	@:noCompletion
	private function get_root():KtnBasic {
		return __root;
	}
}