
extends CharacterBody2D

@export var speed: float = 100.0
@export var water_speed: float = 55.0
@onready var animated_sprite: AnimatedSprite2D = $Sprite2D
@onready var water_overlay: Sprite2D = $WaterOverlay
@onready var player_hud = $PlayerHUD
@export var max_health: float = 100.0
var health: float = 100.0
@export var max_energy: float = 100.0
var energy: float = 100.0

var in_water: bool = false
var last_direction: String = "down"
var submerge_amount: float = 0.0
var target_submerge: float = 0.0

func set_in_water(value: bool):
	in_water = value
	
	if in_water:
		target_submerge = 0.5
	else:
		target_submerge = 0.0
	 
func _physics_process(delta):

	update_nearest_interactable()

	if Input.is_action_just_pressed("interact"):
		if current_interactable != null:
			current_interactable.call("interact", self)

	submerge_amount = move_toward(
		submerge_amount,
		target_submerge,
		delta * 0.5
	)

	water_overlay.visible = submerge_amount > 0.01
	water_overlay.modulate.a = submerge_amount

	var direction = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

	var current_speed = water_speed if in_water else speed

	velocity = direction * current_speed
	move_and_slide()

	update_animation(direction)
	
	if Input.is_action_just_pressed("toggle_torch"):
		toggle_torch()
		
	update_torch_position()

func update_animation(direction: Vector2):
	if direction == Vector2.ZERO:
		animated_sprite.play("idle")
		return
	 
	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			last_direction = "right"
		else:
			last_direction = "left"
			
	else:
		if direction.y > 0:
			last_direction = "down"
		else:
			last_direction = "up"
			
	animated_sprite.play("walk_" + last_direction)
	
func update_player_hud():
	player_hud.update_hud(
		health,
		max_health,
		energy,
		max_energy
	)
func _ready():
	update_player_hud()

@onready var interaction_area: Area2D = $InteractionArea

var nearby_interactables: Array[Area2D] = []
var current_interactable: Area2D = null

func update_nearest_interactable():
	current_interactable = null
	var closest_distance = INF
	
	for area in interaction_area.get_overlapping_areas():
		if not area.is_in_group("interactables"):
			continue
			
		var distance = global_position.distance_to(area.global_position)
		
		if distance < closest_distance:
			closest_distance = distance
			current_interactable = area

var torch_equipped: bool = false

@onready var equipped_torch = $EquippedTorch

func toggle_torch():

	if not GameManager.has_item("torch"):
		print("You don't have a torch.")
		return
		
	torch_equipped = not torch_equipped
	equipped_torch.visible = torch_equipped
	
	if torch_equipped:
		print("Torch Equipped.")
	else:
		print("Torch Unequipped.")

func update_torch_position():
	match last_direction:
		"down":
			equipped_torch.position = Vector2(1,0)
		"up":
			equipped_torch.position = Vector2(1,-2)
		"left":
			equipped_torch.position = Vector2(-10,0)
		"right":
			equipped_torch.position = Vector2(1,0)
