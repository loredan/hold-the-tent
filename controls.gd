class_name Controls
extends Node

signal left_pull
signal left_let_go
signal right_pull
signal right_let_go

@onready var left_prompt: TextureRect = owner.find_child("LeftPrompt")
@onready var right_prompt: TextureRect = owner.find_child("RightPrompt")

enum { KEYBOARD, TOUCH }
var input_mode = KEYBOARD

var left_finger_index = -1
var right_finger_index = -1

func _ready() -> void:
	input_mode = _detect_input_mode()
	
	if input_mode == KEYBOARD:
		(left_prompt.texture as AtlasTexture).atlas = load("res://sprites/A-Key.png")
		(right_prompt.texture as AtlasTexture).atlas = load("res://sprites/L-Key.png")
	else:
		(left_prompt.texture as AtlasTexture).atlas = load("res://sprites/Blank-Sm-Key.png")
		(right_prompt.texture as AtlasTexture).atlas = load("res://sprites/Blank-Sm-Key.png")

func _detect_input_mode() -> int:
	if DisplayServer.is_touchscreen_available():
		return TOUCH
	return KEYBOARD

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

func _unhandled_input(event: InputEvent) -> void:
	if input_mode != TOUCH:
		return
	
	if event is InputEventScreenTouch:
		if !Rect2(Vector2.ZERO, get_viewport().size).has_point(event.position):
			return
		
		var is_left_zone = event.position.x < get_viewport().size.x / 4
		var is_right_zone = event.position.x > get_viewport().size.x / 4 * 3
		
		if event.pressed:
			if is_left_zone:
				left_finger_index = event.index
				emit_signal("left_pull")
			if is_right_zone:
				right_finger_index = event.index
				emit_signal("right_pull")
		else:
			if is_left_zone:
				left_finger_index = -1
				emit_signal("left_let_go")
			if is_right_zone:
				right_finger_index = -1
				emit_signal("right_let_go")
		
	elif event is InputEventScreenDrag:
		var in_viewport = Rect2(Vector2.ZERO, get_viewport().size).has_point(event.position)
		
		if event.index == left_finger_index && (event.position.x > get_viewport().size.x / 4 || !in_viewport):
			emit_signal("left_let_go")
			
		if event.index == right_finger_index && (event.position.x < get_viewport().size.x / 4 * 3 || !in_viewport):
			emit_signal("right_let_go")
