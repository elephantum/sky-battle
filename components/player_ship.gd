extends CharacterBody2D

# Player ship
# Always moves forward
# Steers when player presses left or right

var Rocket = preload("res://components/rocket.tscn")

@onready var cannon_right = [$CannonRight1, $CannonRight2]
var current_cannon_right = 0

@export var is_moving: bool = true
const BASE_SPEED = 200  # 200 px/s speed
#const BASE_SPEED = 0

var angular_speed = PI / 4 # ~45 deg/s

func _physics_process(delta: float) -> void:
	# Add the gravity.
	
	var rot_direction := Input.get_axis("ui_left", "ui_right")
	rotation += angular_speed * rot_direction * delta
	
	var acc_direction := Input.get_axis("ui_down", "ui_up")

	if is_moving:
		velocity = BASE_SPEED * Vector2.from_angle(rotation) * (1 + acc_direction * 0.5)
	else:
		velocity = Vector2.ZERO

	if Input.is_action_just_pressed("fire"):
		var spawner = cannon_right[current_cannon_right]
		current_cannon_right = (current_cannon_right + 1) % len(cannon_right)

		var rocket = Rocket.instantiate()
		get_tree().current_scene.add_child(rocket)
		rocket.start(spawner.global_position, spawner.global_rotation)

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.

	move_and_slide()
