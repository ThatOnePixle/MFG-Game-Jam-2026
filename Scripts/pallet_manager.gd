extends CanvasLayer

@onready var color_rect: ColorRect = $ColorRect

var palettes: Dictionary = {
	"default": [Color("#000000"), Color("#ffffff")],
	"gameboy": [Color("#0f380f"), Color("#9bbc0f")],
	"amber":   [Color("#2b1100"), Color("#ff9900")],
	"cyber":   [Color("#1a0b2e"), Color("#00f5d4")],
}

var current_index: int = 0

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			cycle_palette(1)
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			cycle_palette(-1)

func cycle_palette(step: int) -> void:
	var keys := palettes.keys()
	current_index = posmod(current_index + step, keys.size())
	set_palette_by_name(keys[current_index])

func set_palette_colors(new_a: Color, new_b: Color) -> void:
	var mat := color_rect.material as ShaderMaterial
	mat.set_shader_parameter("target_a", new_a)
	mat.set_shader_parameter("target_b", new_b)

func set_palette_by_name(palette_name: String) -> void:
	if palettes.has(palette_name):
		var pair: Array = palettes[palette_name]
		set_palette_colors(pair[0], pair[1])
