shader_type canvas_item;
uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
uniform float ripple_pixels : hint_range(0.0, 5.0) = 2.0;
uniform float ripple_speed : hint_range(0.0, 5.0) = 1.8;
uniform float flow_speed : hint_range(0.0, 100.0) = 24.0;
uniform float flow_strength : hint_range(0.0, 0.3) = 0.08;
varying vec2 world_pos;

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy;
	}
void fragment() {
	vec4 tile = COLOR;
	if (tile.a <= 0.0) {
		discard;
		}
	float wave = sin(world_pos.y * 0.08 + TIME * ripple_speed);
	vec2 offset = vec2(wave * ripple_pixels * SCREEN_PIXEL_SIZE.x, 0.0);
	vec3 behind_water = texture(screen_texture, SCREEN_UV + offset).rgb;
	float flow_phase = (world_pos.x - TIME * flow_speed) * 0.09;
	float streak = smoothstep(0.65, 1.0, sin(flow_phase + sin(world_pos.y * 0.18)));
	vec3 water_color = mix(behind_water, tile.rgb, tile.a);
	COLOR = vec4(mix(water_color, vec3(1.0), streak * flow_strength * tile.a), 1.0);
	}