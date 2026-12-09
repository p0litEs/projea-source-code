$input v_texcoord0

#include <bgfx_shader.sh>

SAMPLER2D(s_modScene, 0);
uniform vec4 u_modScreen;
uniform vec4 u_modClock;
uniform vec4 u_modParams[4];

void main()
{
	vec4 c = texture2D(s_modScene, v_texcoord0);
	gl_FragColor = vec4(c.rgb, 1.0);
}
