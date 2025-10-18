extends CharacterBody2D
class_name Rocket

const BASE_SPEED = 500  # 500 px/s speed

func start(pos, rot) -> void:
	position = pos
	rotation = rot
	velocity = Vector2.from_angle(rot) * BASE_SPEED

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)
	if collision:
		var collider = collision.get_collider()
		if collider is Ship:
			collider.take_damage()
		elif collider is Target:
			collider.take_damage()
		explode()

func _on_timer_timeout() -> void:
	explode()

var ExplosionScene = preload("res://components/explosion.tscn")

func explode() -> void:
	print("Rocket goes boom")
	queue_free()
	var explosion = ExplosionScene.instantiate()
	get_tree().current_scene.add_child(explosion)
	explosion.position = global_position
	explosion.rotation = global_rotation
