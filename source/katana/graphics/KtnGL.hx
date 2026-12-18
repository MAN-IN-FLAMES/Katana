package katana.graphics;

import katana.util.KtnAssert;
import lime.graphics.OpenGLRenderContext;
import lime.graphics.opengl.GL;
import lime.graphics.opengl.GLProgram;
import lime.graphics.opengl.GLShader;
import lime.utils.DataPointer;

// todo: abstract gl stuff into classes
// - silver

@:allow(katana.KtnGame)
final class KtnGL {
	@:noCompletion static var __gl:OpenGLRenderContext;
	@:noCompletion static var __prog:GLProgram;

	@:noCompletion
	static inline final __VERTEX_SHADER_STR:String = "uniform mat3 uProj;
layout(location = 0) in vec2 aPos;

void main() {
	vec3 pos = u_proj * vec3(aPos, 1.0);
	gl_Position = vec4(pos.xy, 0.0, 1.0);
}";

	@:noCompletion
	static inline final __FRAGMENT_SHADER_STR:String = "uniform vec4 uColor;
out vec4 color;

void main() {
	color = uColor;
}";

	@:noCompletion
	private static function __init():Void {
		__gl = GL.context;
		
		var vtxShader:GLShader = __gl.createShader(GL.VERTEX_SHADER);
		__gl.shaderSource(vtxShader, __VERTEX_SHADER_STR);
		__gl.compileShader(vtxShader);
		
		{
			var res:DataPointer = 0;
			__gl.getProgramiv(__prog, GL.COMPILE_STATUS, res);
			KtnAssert.assert(res == true);
		}
		
		var fragShader:GLShader = __gl.createShader(GL.FRAGMENT_SHADER);
		__gl.shaderSource(fragShader, __FRAGMENT_SHADER_STR);
		__gl.compileShader(fragShader);
		
		{
			var res:DataPointer = 0;
			__gl.getProgramiv(__prog, GL.COMPILE_STATUS, res);
			KtnAssert.assert(res == true);
		}
		
		__prog = __gl.createProgram();
		
		__gl.attachShader(__prog, vtxShader);
		__gl.attachShader(__prog, fragShader);
		
		__gl.deleteShader(vtxShader);
		__gl.deleteShader(fragShader);
		
		__gl.linkProgram(__prog);
	}

	@:noCompletion
	private static function __shutdown():Void {
		__gl.deleteProgram(__prog);
	}

	@:noCompletion
	private static function __draw():Void {
		__gl.useProgram(__prog);

		var time:Float = haxe.Timer.stamp();

		var r:Float = (Math.sin(time) + 1) / 2;
		var g:Float = (Math.sin(time + 2 * Math.PI / 3) + 1) / 2;
		var b:Float = (Math.sin(time + 4 * Math.PI / 3) + 1) / 2;

		__gl.clearColor(r, g, b, 1);
		__gl.clear(GL.COLOR_BUFFER_BIT);
	}
}