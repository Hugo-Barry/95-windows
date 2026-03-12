extends Control

signal captcha_removed

func _on_close_pressed() -> void:
	var tween = create_tween()
	tween.tween_property(self, "modulate", Color(1.0, 0.314, 0.282, 1.0), 0.15)
	tween.tween_callback(queue_free)
	emit_signal("captcha_removed")

func _on_control_complete() -> void:
	var tween = create_tween()
	tween.tween_property(self, "modulate", Color(0.206, 0.708, 0.0, 1.0), 0.15)
	tween.tween_callback(queue_free)
	emit_signal("captcha_removed")
	
