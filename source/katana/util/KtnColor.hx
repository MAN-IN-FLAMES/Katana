package katana.util;

import lime.math.RGBA;

abstract KtnColor(RGBA) from Int to RGBA {
	public static inline var TRANSPARENT:KtnColor = 0x00000000;
	public static inline var BLACK:KtnColor = 0xFF000000;
	public static inline var WHITE:KtnColor = 0xFFFFFFFF;
	public static inline var RED:KtnColor = 0xFFFF0000;
	public static inline var GREEN:KtnColor = 0xFF00FF00;
	public static inline var BLUE:KtnColor = 0xFF1100FF;
}