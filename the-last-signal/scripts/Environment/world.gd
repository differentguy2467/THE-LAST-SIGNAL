extends Node2D

func _ready():
	if GameManager.return_to_house:
		$Player.global_position = $HouseExitSpawn.global_position
		GameManager.return_to_house = false
		
	if GameManager.return_to_tower:
		$Player.global_position = $TowerExitSpawn.global_position
		GameManager.return_to_tower = false
		
	if GameManager.return_to_castle:
		$Player.global_position = $CastleExitSpawn.global_position
		GameManager.return_to_castle = false
		

  
