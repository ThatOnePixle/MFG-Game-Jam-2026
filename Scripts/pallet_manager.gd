extends CanvasLayer

@onready var color_rect: ColorRect = $ColorRect

var palettes: Dictionary = {
	"1": [Color("379472"), Color("#000000")],
	"2": [Color("7bb6bfff"), Color("10242cff")],
	"3": [Color("a9cc10ff"), Color("#0f380f")],
	"4": [Color("d8d8d8ff"), Color("1e1e1eff")],
	"5": [Color("d6c264ff"), Color("422811ff")],
	"6": [Color("00c45bff"), Color("042550ff")],
	"7": [Color("#00f5d4"), Color("1a0b2e")],
	"8": [Color("dba398ff"), Color("2a232eff")],
	"9": [Color("#ff9900"), Color("#2b1100")],
	"10": [Color("a020e5ff"), Color("480027ff")],
	"11": [Color("#e31a33"), Color("#170400")],
}

#var current_index: int = 0

#func _unhandled_input(event: InputEvent) -> void:
	#if event is InputEventMouseButton and event.pressed:
		#if event.button_index == MOUSE_BUTTON_LEFT:
			#cycle_palette(1)
		#elif event.button_index == MOUSE_BUTTON_RIGHT:
			#cycle_palette(-1)
#
#func cycle_palette(step: int) -> void:
	#var keys := palettes.keys()
	#current_index = posmod(current_index + step, keys.size())
	#set_palette_by_name(keys[current_index])

func set_palette_colors(new_a: Color, new_b: Color) -> void:
	var mat := color_rect.material as ShaderMaterial
	mat.set_shader_parameter("target_a", new_a)
	mat.set_shader_parameter("target_b", new_b)

func set_palette_by_name(palette_name: String) -> void:
	if palettes.has(palette_name):
		var pair: Array = palettes[palette_name]
		set_palette_colors(pair[0], pair[1])
