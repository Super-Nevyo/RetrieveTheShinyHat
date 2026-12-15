shader_type canvas_item;
uniform float period = 2.6;
uniform float width = 0.1;
uniform float strength = 1.3;
uniform vec4 shine_color : source_color = vec4(1.0, 0.92, 0.7, 1.0);
uniform vec2 area_origin = vec2(0.0, 0.0);
uniform vec2 area_size = vec2(320.0, 192.0);
varying vec2 world_position;
void vertex() {
	world_position = (
		MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)
	).xy;
}
void fragment() {
	vec4 b = texture(TEXTURE, UV);

	vec2 area_uv = (world_position - area_origin)
		/ max(area_size, vec2(1.0));
	float t = fract(TIME / period) * 2.2 - 0.6;
	float d = (
		area_uv.x + (1.0 - area_uv.y) * 0.6
	) / 1.6;
	float band = 1.0 - smoothstep(
		0.0, width, abs(d - t)
	);
	float core = 1.0 - smoothstep(
		0.0, width * 0.25, abs(d - t)
	);
	COLOR = vec4(
		b.rgb + shine_color.rgb *
		(band * 0.6 + core * 0.8) *
		strength * b.a,
		b.a
	);
}