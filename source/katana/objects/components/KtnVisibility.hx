package katana.objects.components;

import katana.objects.components.KtnComponent.KtnComponentArgs;

class KtnVisibilityArgs {
	public var defaultVal:Bool;
	private function new() {}
	public static function supply(defaultVal:Bool) {
		var out:KtnVisibilityArgs = new KtnVisibilityArgs();
		out.defaultVal = defaultVal;
		return out;
	}
}

class KtnVisibility extends KtnComponent {
	public var value:Bool;

	override private function init(?args:KtnComponentArgs):Bool {
		final visibArgs:KtnVisibilityArgs = Std.downcast(args, KtnVisibilityArgs);
		if (visibArgs == null) value = true;
		else value = visibArgs.defaultVal;
		return true;
	}
}