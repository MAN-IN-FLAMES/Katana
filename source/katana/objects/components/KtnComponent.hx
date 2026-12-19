package katana.objects.components;

import cpp.vm.WeakRef;
import katana.util.KtnRef;

typedef KtnComponentArgs = {}

@:allow(katana.objects.KtnObject)
class KtnComponent {
	public var obj(get, never):KtnObject;

	@:noCompletion
	private var __obj:WeakRef<KtnObject>;

	@:noCompletion
	private final function new(obj:KtnObject) {
		__obj = new WeakRef<KtnObject>(obj);
	}

	private function init(?args:KtnComponentArgs):Bool { return true; }
	private function update(dt:Float):Void {}
	private function draw():Void {}

	private function destroy(?ref:KtnRef<KtnComponent>) {
		ref = new KtnRef<KtnComponent>(this);
		ref.release();
	}

	@:noCompletion
	private final function get_obj():KtnObject {
		return __obj.get();
	}
}