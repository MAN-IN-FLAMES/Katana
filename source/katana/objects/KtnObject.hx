package katana.objects;

import katana.objects.components.KtnComponent;
import katana.util.KtnRef;

class KtnObject extends KtnBasic {
	private var components:Array<KtnComponent>;

	public function new() {
		super();
		components = [];
	}

	@:generic
	public function addComponent<T:KtnComponent>(componentClass:Class<T>, ?args:KtnComponentArgs):T {
		final cached:T = getComponent(componentClass);
		if (cached != null) return cached;

		final out:T = Type.createInstance(componentClass, [this]);
		
		if (out.init(args)) {
			components.push(out);
			return out;
		}
		
		return null;
	}

	@:generic
	public function getComponent<T:KtnComponent>(componentClass:Class<T>) {
		for (component in components) {
			final cached:T = Std.downcast(component, componentClass);
			if (cached != null) return cached;
		}

		return null;
	}

	override private function update(dt:Float):Void {
		super.update(dt);
		for (component in components) component.update(dt);
	}

	override private function draw():Void {
		super.draw();
		for (component in components) component.draw();
	}

	override public function destroy(?ref:KtnRef<KtnBasic>):Void {
		while (components.length != 0) {
			var component:KtnComponent = components.pop();
			component.destroy();
		}

		super.destroy();
	}
}