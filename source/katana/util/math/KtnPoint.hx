package katana.util.math;

class KtnPoint2D {
	public var x:Float;
	public var y:Float;

	public function new(x:Float = 0, y:Float = 0) {
		this.x = x;
		this.y = y;
	}

	public function clone():KtnPoint2D {
		return new KtnPoint2D(x, y);
	}
}

class KtnPoint3D extends KtnPoint2D {
	public var z:Float;

	override public function new(x:Float = 0, y:Float = 0, z:Float = 0) {
		super(x, y);
		this.z = z;
	}

	override public function clone():KtnPoint3D {
		return new KtnPoint3D(x, y, z);
	}
}