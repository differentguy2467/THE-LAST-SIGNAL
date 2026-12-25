extends Node2D

func _ready():
	if GameManager.entering_house:
		$Player.global_position = $HouseEntrySpawn.global_position
		GameManager.entering_house = false
	
