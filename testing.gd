extends Control

const TYPE_THE_PHRASE = preload("uid://cbs26rlgxxs4v")

func _on_control_captcha_removed() -> void:
	var instance = TYPE_THE_PHRASE.instantiate()
	add_child(instance)
	
	instance.captcha_removed.connect(_on_control_captcha_removed)
	
	# Wait two frames for layout to finish
	await get_tree().process_frame
	await get_tree().process_frame
	
	var screen_size = get_tree().root.get_viewport().get_visible_rect().size
	var instance_size = instance.get_child(0).get_rect().size
	
	instance.position = Vector2(
		randf_range(0, screen_size.x - instance_size.x),
		randf_range(0, screen_size.y - instance_size.y)
	)
