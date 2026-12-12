shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;

uniform vec4 target_a : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform vec4 target_b : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float min_brightness : hint_range(0.0, 1.0) = 0.2;
uniform float max_brightness : hint_range(0.0, 1.0) = 0.8;

void fragment() {
	vec4 screen_color = texture(screen_texture, SCREEN_UV);
	float brightness = dot(screen_color.rgb, vec3(0.299, 0.587, 0.114));
	
	// Stretch actual color range to full 0.0 - 1.0 contrast
	float factor = smoothstep(min_brightness, max_brightness, brightness);
	
	COLOR = mix(target_a, target_b, factor);
}