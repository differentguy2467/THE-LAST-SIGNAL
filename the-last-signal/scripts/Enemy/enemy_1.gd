extends CharacterBody2D

@export var max_health: int = 40
var health: int = 40
@export var move_speed: float = 65.0
@export var detection_range: float = 150.0
@export var attack_range: float = 30.0

@export var min_damage: int = 5
@export var max_damage: int = 12
@export var attack_cooldown: float = 1.5
@export var attack_windup: float = 0.3

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var player: CharacterBody2D
var last_direction: String = "down"

var is_attacking: bool = false
var is_dead: bool = false
var cooldown_timer: float = 0.0

func _ready():
	player = get_tree().get_first_node_in_group("player")
	
	animated_sprite.play("down_idle")
	
func _physics_process(delta):
	if is_dead:
		return
		
	if cooldown_timer > 0:
		cooldown_timer -= delta
		
	if not is_instance_valid(player):
		player = get_tree().get_first_node_in_group("player")
		velocity = Vector2.ZERO
		return
		
	var distance = global_position.distance_to(player.global_position)
	
	if distance > detection_range:
		velocity = Vector2.ZERO
		update_idle_animation()
		move_and_slide()
		return
	
	update_direction()
	
	if is_attacking:
		velocity = Vector2.ZERO
		
	elif distance <= attack_range:
		velocity = Vector2.ZERO
		update_idle_animation()
		
		if cooldown_timer <= 0:
			attack_player()
			
	else:
		velocity = global_position.direction_to(player.global_position) * move_speed
		update_walk_animation()
		
	move_and_slide()
	
func update_direction():
	var direction = player.global_position - global_position
	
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
			
func update_walk_animation():
	var animation_name = ""
	
	match last_direction:
		"down":
			animation_name = "down_walk"
		"up":
			animation_name = "up_walk"
		"left":
			animation_name = "side_left_walk"
		"right":
			animation_name = "side_right_walk"
			
	if animated_sprite.animation != animation_name:
		animated_sprite.play(animation_name)
		
func update_idle_animation():
	var animation_name = ""
	
	match last_direction:
		"down":
			animation_name = "down_idle"
		"up":
			animation_name = "up_idle"
		"left":
			animation_name = "side_left_idle"
		"right":
			animation_name = "side_right_idle"
			
	if animated_sprite.animation != animation_name:
		animated_sprite.play(animation_name)
	
func attack_player():
	if is_attacking or is_dead:
		return
		
	is_attacking = true
	velocity = Vector2.ZERO
	
	var attack_animation = ""
	
	match last_direction:
		"down":
			attack_animation = "down_attack"
		"up":
			attack_animation = "up_attack"
		"left":
			attack_animation = "side_left_attack"
		"right":
			attack_animation = "side_right_attack"
			
	animated_sprite.play(attack_animation)
	
	perform_attack()
	
func perform_attack():
	await get_tree().create_timer(attack_windup).timeout
	
	if not is_instance_valid(player):
		finish_attack()
		return
		
	var distance = global_position.distance_to(player.global_position)
	
	if distance <= attack_range:
		var damage = randf_range(min_damage, max_damage)
		player.take_damage(damage)
		print("Enemy dealt ", damage, "damage!")
		
	await animated_sprite.animation_finished
	
	finish_attack()
	
func finish_attack():
	is_attacking = false
	cooldown_timer = attack_cooldown
	
	if not is_dead:
		update_idle_animation()
	
func take_damage(amount: int):
	if is_dead:
		return
		
	health -= amount
	print("Enemy health: ",health)
	
	if health <= 0:
		die()
		
func die():
	if is_dead:
		return
		
	is_dead = true
	is_attacking = false
	velocity = Vector2.ZERO
	
	$CollisionShape2D.set_deferred("disabled", true)
	
	var death_animation = ""
	
	match last_direction:
		"left", "up":
			death_animation = "side_left_death"
		"right", "down":
			death_animation = "side_right_death"
			 
	animated_sprite.play(death_animation)
	
	await animated_sprite.animation_finished
	
	queue_free()
