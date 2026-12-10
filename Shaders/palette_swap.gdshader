shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;

uniform vec4 source_a : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform vec4 target_a : source_color = vec4(0.1, 0.1, 0.2, 1.0);
uniform vec4 source_b : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform vec4 target_b : source_color = vec4(0.95, 0.9, 0.7, 1.0);
uniform float threshold : hint_range(0.0, 0.5) = 0.05;

void fragment() {
	vec4 screen_color = texture(screen_texture, SCREEN_UV);
	
	if (distance(screen_color.rgb, source_a.rgb) < threshold) {
		screen_color.rgb = target_a.rgb;
	} else if (distance(screen_color.rgb, source_b.rgb) < threshold) {
		screen_color.rgb = target_b.rgb;
	}
	
	COLOR = screen_color;
}