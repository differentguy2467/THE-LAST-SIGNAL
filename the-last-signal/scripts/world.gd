extends Node2D

func _ready():
	if GameManager.return_to_house:
		$Player.global_position = $HouseExitSpawn.global_position
		GameManager.return_to_house = false
