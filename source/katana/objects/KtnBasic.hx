package katana.objects;

import cpp.vm.WeakRef;
import katana.util.KtnRef;

@:allow(katana.KtnScene)
class KtnBasic {
	public var parent(get, never):KtnBasic;
	private var children:Array<KtnBasic>;

	@:noCompletion
	private var __parent:WeakRef<KtnBasic>;

	public function new() {
		children = [];
		__parent = new WeakRef<KtnBasic>(null);
	}

	public function addChild(basic:KtnBasic):Bool {
		if (basic == null || basic == this || basic.__isDescendantOf(this) || children.contains(basic)) return false;

		basic.removeFromParent();
		basic.__parent.set(this);
		
		children.push(basic);
		
		return true;
	}

	private function update(dt:Float):Void {}
	private function draw():Void {}

	public function destroy(?ref:KtnRef<KtnBasic>):Void {
		ref = new KtnRef<KtnBasic>(this);
		var basic:KtnBasic = ref.get();
		basic.removeFromParent();
		ref.release();
	}

	public function recursiveDestroy():Void {
		for (basic in children) basic.recursiveDestroy();
		destroy();
	}

	public function removeChild(basic:KtnBasic):Bool {
		if (basic.parent != this) return false;
		children.remove(basic);
		basic.__parent.set(null);
		return true;
	}

	public function removeFromParent():Bool {
		if (parent != null) {
			parent.removeChild(this);
			return true;
		}

		return false;
	}

	public function childCount():Int {
		return children.length;
	}

	public function recursiveChildCount():Int {
		var out:Int = childCount();
		for (basic in children) out += basic.recursiveChildCount();
		return out;
	}

	@:noCompletion
	private final function __update(dt:Float):Void {
		for (basic in children) basic.__update(dt);
		update(dt);
	}

	@:noCompletion
	private final function __draw():Void {
		for (basic in children) basic.__draw();
		draw();
	}

	@:noCompletion
	private final function __isDescendantOf(basic:KtnBasic):Bool {
		var p:KtnBasic = parent;
		
		while (p != null) {
			if (p == basic) return true;
			p = p.parent;
		}

		return false;
	}

	@:noCompletion
	private final function get_parent():KtnBasic {
		return __parent.get();
	}
}