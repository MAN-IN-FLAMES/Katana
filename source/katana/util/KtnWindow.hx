package katana.util;

import lime.app.Application;
import lime.system.Display;
import lime.ui.Window;

class KtnWindow {
	public static var mainWindow(get, never):Window;
	private static function get_mainWindow():Window
		return Application.current.window;

	public static function setWindowSize(width:Int, height:Int, ?window:Int = 0):Void {
		final win:Window = Application.current.windows[window];

		win.width = width;
		win.height = height;
	}

	public static function centerWindow(?window:Int = 0):Void {
		final win:Window = Application.current.windows[window];
		final curDisplay:Display = win.display;

		win.x = Std.int((curDisplay.bounds.width / 2) - (win.width / 2));
		win.y = Std.int((curDisplay.bounds.height / 2) - (win.height / 2));
	}

	// OpenFL Remnant
	/*public static function setRenderSize(width:Int, height:Int, ?updateWindow:Bool = true):Void {
		stage.width = width;
		stage.height = height;

		if (!stage.window.fullscreen && updateWindow) {
			setWindowSize(width, height);
			centerWindow();
		}
	}*/
}