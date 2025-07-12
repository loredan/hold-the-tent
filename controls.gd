class_name Controls
extends Node

signal left_pull
signal left_let_go
signal right_pull
signal right_let_go

enum { KEYBOARD, TOUCH }
var input_mode = KEYBOARD

func _input(event: InputEvent) -> void:
	if input_mode == KEYBOARD:
		_handle_keyboard(event)

func _handle_keyboard(event: InputEvent):
	if event.is_action_pressed("left_pull"):
		emit_signal("left_pull")
	if event.is_action_released("left_pull"):
		emit_signal("left_let_go")
	if event.is_action_pressed("right_pull"):
		emit_signal("right_pull")
	if event.is_action_released("right_pull"):
		emit_signal("right_let_go")
