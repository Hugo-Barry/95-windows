extends Control
var dragging := false
var drag_offset := Vector2.ZERO
static var top_z := 0
var cached_window_size := Vector2.ZERO

func _ready():
	await get_tree().process_frame
	await get_tree().process_frame
	cached_window_size = get_parent().get_parent().get_child(0).get_rect().size

func _gui_input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			dragging = true
			drag_offset = get_parent().get_parent().position - get_global_mouse_position()
			top_z += 1
			get_parent().get_parent().z_index = top_z

func _input(event):
	if dragging:
		if event is InputEventMouseMotion:
			var screen_size = get_tree().root.get_viewport().get_visible_rect().size
			var window = get_parent().get_parent()
			
			var new_pos = get_global_mouse_position() + drag_offset
			
			new_pos.x = clampf(new_pos.x, 0, screen_size.x - cached_window_size.x)
			new_pos.y = clampf(new_pos.y, 0, screen_size.y - cached_window_size.y)
			
			window.position = new_pos
		elif event is InputEventMouseButton and not event.pressed:
			dragging = false
