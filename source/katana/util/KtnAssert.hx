
package katana.util;

import haxe.macro.Expr;
import haxe.macro.ExprTools;

final class KtnAssert {
	public static macro function assert(expr:Expr, ?msg:ExprOf<String>):Expr {
		#if debug
		final code:String = ExprTools.toString(expr);
		final message:Expr = msg != null ? msg : macro "";

		return macro {
			if (!($expr)) {
				final info:String = $v{code} + ($message != "" ? ": " + $message : "");
				throw haxe.CallStack.toString(haxe.CallStack.callStack()) + "\nAssertion failed: " + info;
			}
		};
		#else
		return macro {};
		#end
	}
}
