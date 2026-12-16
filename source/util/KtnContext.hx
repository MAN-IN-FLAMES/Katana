package util;

import lime.ui.Window;
import openfl.display.Stage;
import openfl.system.Capabilities;
import util.KtnPoint.KtnPoint2D;

class KtnContext {
	public static function init(stage:Stage) {
		_stage = stage;
	}

	private static var _stage:Stage;
	private static var _window(get, never):Window;
	private static function get__window():Window
		return _stage.window;

	public static var windowSize(get, never):KtnPoint2D;
	static function get_windowSize():KtnPoint2D
		return new KtnPoint2D(_window.width, _window.height);

	public static function setWindowSize(width:Int, height:Int):Void {
		_window.width = width;
		_window.height = height;
	}

	public static function centerWindow():Void {
		_window.x = Std.int((Capabilities.screenResolutionX / 2) - (_window.width / 2));
		_window.y = Std.int((Capabilities.screenResolutionY / 2) - (_window.height / 2));
	}

	public static function setRenderSize(width:Int, height:Int, ?updateWindow:Bool = true):Void {
		_stage.width = width;
		_stage.height = height;

		if (!_stage.window.fullscreen && updateWindow) {
			setWindowSize(width, height);
			centerWindow();
		}
	}
}