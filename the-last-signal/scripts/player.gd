
extends CharacterBody2D

@export var speed: float = 100.0
@export var water_speed: float = 55.0

var in_water: bool = false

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
