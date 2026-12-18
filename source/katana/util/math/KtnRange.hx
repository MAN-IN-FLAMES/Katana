package katana.util.math;

final class KtnRange {
	public var min:Float;
	public var max:Float;

	public function new (min:Float, max:Float) {
		this.min = min;
		this.max = max;
	}

	public function clamp(value:Float):Float {
		return Math.min(max, Math.max(min, value));
	}

	public function wrap(value:Float):Float {
		final range:Float = max - min + 1;
		return (((value - min) % range) + range) % range + min;
	}

	public function clone():KtnRange {
		return new KtnRange(min, max);
	}
}