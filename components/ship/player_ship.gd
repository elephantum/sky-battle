extends Ship

func _physics_process(delta: float) -> void:
	rot_direction = Input.get_axis("ui_left", "ui_right")
	acc_direction = Input.get_axis("ui_down", "ui_up")

	if Input.is_action_just_pressed("fire"):
		fire_right()
		fire_left()

	super._physics_process(delta)
