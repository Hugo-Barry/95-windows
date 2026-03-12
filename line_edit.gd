extends Control

signal complete

@onready var input: LineEdit = $NinePatchRect/LineEdit
const TARGET := "ilovecopilot"

func _ready() -> void:
	input.text_changed.connect(_on_text_changed)

func _on_text_changed(new_text: String) -> void:
	var sanitized := new_text.to_lower().replace(" ", "")
	if sanitized == TARGET:
		emit_signal("complete")
