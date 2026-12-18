package katana.util;

import lime.app.Application;
import lime.system.Display;
import lime.ui.Window;

// Possibly adapt to `KtnApplication` and allow general manipulation of app?
class KtnWindow {
	public static var windows(get, never):Array<Window>;
	private static function get_windows():Array<Window>
		return Application.current.windows;

	public static var window(get, never):Window;
	private static function get_window():Window
		return windows[0];

	public static function setWindowSize(width:Int, height:Int, ?id:Int = 0):Void {
		final window:Window = windows[id];

		window.width = width;
		window.height = height;
	}

	public static function centerWindow(?id:Int = 0):Void {
		final window:Window = windows[id];
		final curDisplay:Display = window.display;

		window.x = Std.int((curDisplay.bounds.width / 2) - (window.width / 2));
		window.y = Std.int((curDisplay.bounds.height / 2) - (window.height / 2));
	}
}