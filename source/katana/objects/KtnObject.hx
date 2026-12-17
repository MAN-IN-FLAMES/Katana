package katana.objects;

import katana.objects.components.KtnComponent;
import katana.util.KtnRef;


class KtnObject extends KtnBasic {
	private var components:Array<KtnComponent>;

	override public function new() {
		super();
		components = [];
	}

	public function addComponent(component:KtnComponent):Bool {
		if (component == null) return false;

		// component is already owned by an object
		if (component.__obj.get() != null) return false;
		if (!component.init()) return false;

		component.__obj.set(this);
		components.push(component);

		return true;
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