package katana;

// import katana.graphics.KtnGL;
import lime.app.Application;
import lime.graphics.RenderContext;

class KtnGame extends Application {
	@:noCompletion
	private var __scene:KtnScene;

	override public function new() {
		super();

		// KtnGL.__init();
		
		// this.window.setMinSize(Std.int(winAttr.minSize.x), Std.int(winAttr.minSize.y));
		// if (winAttr.maxSize != null) __app.window.setMaxSize(Std.int(winAttr.maxSize.x), Std.int(winAttr.maxSize.y));

		// Messing with the window within the new call doesn't work for some reason.
		// Something possibly isn't initalized yet at this point, can't figure out what that is despite reading through Application.
	}

	// I made this apart of the super constructor but it just looked weird to me.
	// Up to you how you want to handle this, Silver.
	private function setScene(scene:KtnScene):Void {
		if (__scene != null) {
			__scene.destroy();
		}

		__scene = scene;
	}

	override public function update(dt:Int):Void {
		super.update(dt);

		if (__scene != null)
			__scene.update(dt / 1000);
	}

	override public function render(context:RenderContext):Void {
		super.render(context);

		if (__scene != null)
			__scene.draw();
	}
}