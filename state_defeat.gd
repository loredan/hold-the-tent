extends State

@onready var tent: Tent = owner.find_child("Tent")
@onready var left_rope: Rope = owner.find_child("left_rope")
@onready var right_rope: Rope = owner.find_child("right_rope")

func enter():
	tent.collapse()
	left_rope.let_go()
	right_rope.let_go()
