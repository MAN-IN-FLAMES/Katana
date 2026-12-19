package;

import katana.KtnScene;
import katana.objects.KtnObject;
import katana.objects.components.KtnVisibility;
import katana.objects.components.collider.KtnHitbox2D;
import katana.util.math.geometry.KtnRectangle;

class TestScene extends KtnScene {
	public function new() {
		super();

		var obj = new KtnObject();

		var hitboxRect:KtnRectangle = new KtnRectangle(0, 0, 300, 300);
		var hitbox:KtnHitbox2D = obj.addComponent(KtnHitbox2D, KtnHitbox2DArgs.supply(hitboxRect));
		
		this.addObject(obj);
		
		var objVisibility = obj.getComponent(KtnVisibility);
		trace('object rect: ${hitbox.x}, ${hitbox.y}, ${hitbox.width}, ${hitbox.height} | visibility: ${objVisibility.value}');
	}
}