class_name GameProgressBar
extends Control

@onready var fill: ColorRect = $Fill
@onready var maxWidth = $Background.size.x

func update_progress(ratio: float):
	if fill:
		fill.size.x = maxWidth * ratio
