shader_type canvas_item;
render_mode unshaded, blend_disabled;

// From the last BackBufferCopy
uniform sampler2D screen_tex : hint_screen_texture, filter_nearest;
uniform float strength : hint_range(0.0, 1.0) = 1.0;
uniform float multiplier = 1.0;

vec3 read(vec2 uv, vec2 px) {
	// To avoid sampling outside of the image
	uv = clamp(uv, px * 0.5, 1.0 - px * 0.5);
	return textureLod(screen_tex, uv, 0.0).rgb;
}

void fragment() {
	vec2 px = SCREEN_PIXEL_SIZE;
	px.x *= 1.5 * multiplier;
	vec2 uv = SCREEN_UV;

	vec3 center = read(uv, px);
	vec3 blur = center * 0.5
		+ read(uv + vec2( px.x, 0.0), px) * 0.25
		+ read(uv + vec2(-px.x, 0.0), px) * 0.25;

	COLOR = vec4(mix(center, blur, strength), 1.0);
}
