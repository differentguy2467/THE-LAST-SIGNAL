
extends CharacterBody2D

@export var speed: float = 100.0
@export var water_speed: float = 55.0
@onready var animated_sprite: AnimatedSprite2D = $Sprite2D

var in_water: bool = false
var last_direction: String = "down"

func set_in_water(value: bool):
	in_water = value
	 
func _physics_process(_delta):
	var direction = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)
	var current_speed = water_speed if in_water else speed
	
	
	velocity = direction * current_speed
	move_and_slide()
	
	update_animation(direction)
	
func update_animation(direction: Vector2):
	if direction == Vector2.ZERO:
		animated_sprite.play("idle")
		return
	 
	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			last_direction = "right"
		else:
			last_direction = "left"
			
	else:
		if direction.y > 0:
			last_direction = "down"
		else:
			last_direction = "up"
			
	animated_sprite.play("walk_" + last_direction)
	
	
