extends Area2D

var player_near_door = false

func _on_body_entered(body):
	if body.is_in_group("player"):
		player_near_door = true
		
func _on_body_exited(body):
	if body.is_in_group("player"):
		player_near_door = false
		
func _process(_delta):
	if player_near_door and Input.is_action_just_pressed("interact"):
		GameManager.entering_castle = true
		get_tree().change_scene_to_file("res://scenes/interiors/CastleInterior.tscn")
