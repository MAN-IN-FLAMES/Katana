package katana.objects.components;

import cpp.vm.WeakRef;
import katana.util.KtnRef;

@:allow(katana.objects.KtnObject)
class KtnComponent {
	public var obj(get, never):KtnBasic;

	@:noCompletion
	private var __obj:WeakRef<KtnBasic>;

	private function init():Bool {
		__obj = new WeakRef<KtnBasic>(null);
		return true; 
	}

	private function update(dt:Float):Void {}
	private function draw():Void {}

	private function destroy(?ref:KtnRef<KtnComponent>) {
		ref = new KtnRef<KtnComponent>(this);
		ref.release();
	}

	@:noCompletion
	private final function get_obj():KtnBasic {
		return __obj.get();
	}
}