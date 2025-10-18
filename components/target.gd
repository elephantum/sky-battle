extends StaticBody2D
class_name Target

var ExplosionScene = preload("res://components/explosion.tscn")

func take_damage():
	print("target hit")
	queue_free()

	var explosion = ExplosionScene.instantiate()
	get_tree().current_scene.add_child(explosion)
	explosion.position = global_position
	explosion.rotation = global_rotation
