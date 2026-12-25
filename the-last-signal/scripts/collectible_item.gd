extends Area2D

@export var item_id: String = "torch"
@export var item_name: String = "Torch"

func interact(_player):
	GameManager.add_item(item_id)
	
	print("Collected: ", item_name)
	
	queue_free()
