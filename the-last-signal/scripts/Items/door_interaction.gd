extends Area2D

@export var required_key: String = "outskirts_key"
@export var door_name: String = "Locked Door"

var is_unlocked: bool = false

@onready var door_collision = get_parent().get_node("CollisionShape2D")
@onready var door_visual = get_parent().get_node("DoorVisual")


func interact(_player):
	print("DOOR INTERACTION CALLED")
	
	if is_unlocked:
		print(door_name, " is already unlocked.")
		return
		
	if GameManager.has_item(required_key):
		unlock_door()
	else:
		print(door_name, " if locked. You need a key.")
		
func unlock_door():
	is_unlocked = true
	door_collision.set_deferred("disabled", true)
	door_visual.modulate = Color(0.5, 0.8, 0.5, 0.55)
	print(door_name,  "unlocked!")
