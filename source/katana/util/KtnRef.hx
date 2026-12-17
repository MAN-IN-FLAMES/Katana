package katana.util;

class KtnRef<T> {
	@:noCompletion
    private var __obj:T;

    public function new(obj:T) {
        __obj = obj;
    }

	public function get():T {
		return __obj;
	}

	public function release():Void {
		__obj = null;
	}
}