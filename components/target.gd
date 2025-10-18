extends Area2D

func _ready() -> void:
	connect("body_entered", _on_body_entered)


func _on_body_entered(body):
	print("hit by %s" % body)
	if body is Rocket:
		print("and it is a rocket")
		body.explode()
		queue_free()
