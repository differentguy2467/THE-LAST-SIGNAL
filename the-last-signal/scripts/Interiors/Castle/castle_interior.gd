extends Node2D

func _ready():
	if GameManager.entering_castle:
		$Player.global_position = $CastleEntrySpawn.global_position
		GameManager.entering_castle = false
