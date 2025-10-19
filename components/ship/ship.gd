extends CharacterBody2D

class_name Ship

# Base class for Player and AI ships
# Always moves forward
# Steers when player presses left or right

@export var is_moving: bool = true
@export var color: Color = Color.BEIGE:
	set = set_color

var RocketScene = preload("res://components/rocket.tscn")

@onready var cannon_right = [$CannonRight1, $CannonRight2]
var current_cannon_right = 0

@onready var cannon_left = [$CannonLeft1, $CannonLeft2]
var current_cannon_left = 0

const BASE_SPEED = 150  # 150 px/s speed
#const BASE_SPEED = 0

var angular_speed = PI / 4 # ~45 deg/s

var rot_direction: float = 0
var acc_direction: float = 0

var current_hp = 50

@onready var rects = [$ColorRect, $ColorRect2, $ColorRect3, $ColorRect4]
func set_color(new_color) -> void:
	color = new_color
	update_color()

func update_color() -> void:
	if rects:
		for r in rects:
			r.color = color

func _ready() -> void:
	update_color()

func fire_right() -> void:
	var spawner = cannon_right[current_cannon_right]
	current_cannon_right = (current_cannon_right + 1) % len(cannon_right)
	fire_rocket_from_spawner(spawner)

func fire_left() -> void:
	var spawner = cannon_left[current_cannon_left]
	current_cannon_left = (current_cannon_left + 1) % len(cannon_left)
	fire_rocket_from_spawner(spawner)

func fire_rocket_from_spawner(spawner) -> void:
	var rocket = RocketScene.instantiate()
	get_tree().current_scene.add_child(rocket)
	rocket.start(spawner.global_position, spawner.global_rotation)

@onready var hp_label = $HPLabel
@onready var hp_label_text = $HPLabel/HPLabelText
func _process(delta: float) -> void:
	hp_label.rotation = -global_rotation
	hp_label_text.text = "%s%%" % current_hp

func _physics_process(delta: float) -> void:
	# Add the gravity.
	
	rotation += angular_speed * rot_direction * (1 - acc_direction * 0.5) * delta
	
	if is_moving:
		velocity = BASE_SPEED * Vector2.from_angle(rotation) * (1 + acc_direction * 0.5)
	else:
		velocity = Vector2.ZERO

	move_and_slide()

func take_damage() -> void:
	print("Ship is hit")
	current_hp -= 10
	
	if current_hp <= 0:
		explode()

var ExplosionScene = preload("res://components/explosion.tscn")

func explode() -> void:
	print("Ship goes boom")
	queue_free()
	var explosion = ExplosionScene.instantiate()
	get_tree().current_scene.add_child(explosion)
	explosion.position = global_position
	explosion.rotation = global_rotation
