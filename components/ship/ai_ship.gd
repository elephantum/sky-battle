extends Ship

class_name AIShip

func _physics_process(delta: float) -> void:
	rot_direction = -1
	
	super._physics_process(delta)
