extends CharacterBody2D
class_name Rocket

const BASE_SPEED = 500  # 500 px/s speed

var Explosion = preload("res://components/explosion.tscn")

func start(pos, rot) -> void:
	position = pos
	rotation = rot
	velocity = Vector2.from_angle(rot) * BASE_SPEED

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	move_and_slide()

func _on_timer_timeout() -> void:
	explode()

func explode() -> void:
	print("Rocket goes boom")
	queue_free()
	var explosion = Explosion.instantiate()
	get_tree().current_scene.add_child(explosion)
	explosion.position = global_position
	explosion.rotation = global_rotation
