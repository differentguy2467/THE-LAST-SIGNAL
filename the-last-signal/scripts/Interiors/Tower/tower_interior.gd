extends Node2D

func _ready():
	if GameManager.entering_tower:
		$Player.global_position = $TowerEntrySpawn.global_position
		GameManager.entering_tower = false
