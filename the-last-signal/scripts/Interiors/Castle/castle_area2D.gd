extends Area2D

@onready var prompt = get_node_or_null("../../../UI/ExitPrompt")

var player_nearby = false

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _process(_delta):
	if player_nearby and Input.is_action_just_pressed("interact"):
		GameManager.return_to_castle = true
		get_tree().change_scene_to_file("res://scenes/world.tscn")
		print("Exit interaction triggered")

func _on_body_entered(body):
	if body is CharacterBody2D:
		player_nearby = true
		if prompt:
			prompt.show()

func _on_body_exited(body):
	if body is CharacterBody2D:
		player_nearby = false
		if prompt:
			prompt.hide()
		
