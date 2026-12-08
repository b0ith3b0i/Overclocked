class_name enemy
extends CharacterBody2D

@export var gravity: bool = false
@export var health = 50
@export var damage = 1
@export var fire_rate = 0.5
var angle 
var angle_to_player
@onready var time: Timer = $Timer
@onready var plyer = get_tree().get_first_node_in_group("player")
@export var enemy_can_shoot: bool = true
@export var enemy_bullet = preload("res://Scenes/Enemy/enemy_bullet_test.tscn")
func _physics_process(delta: float) -> void:
	# Add the gravity
	if gravity:
		if not is_on_floor():
			velocity += get_gravity() * delta

func take_damage(amount: int) -> void:
	health -= amount


	
func shoot():
	if not enemy_can_shoot:
		return
	enemy_can_shoot = false
	
	# Creates a clone of the bullet to shoot
	var eb = enemy_bullet.instantiate()
	call_deferred("add_child", eb)
	eb.global_transform  = global_transform 
	# Tried to add bullet speed and it just didnt work ill fix it later
	#b.global_transform = bullet_speed_mult
	eb.rotation = global_position.angle_to_point(plyer.global_position)
	
	# Adds a cooldown to shooting, the lower fire_rate is, the faster you can shoot, this is not a multiplier
	await get_tree().create_timer(fire_rate).timeout
	enemy_can_shoot = true

## This currently works, but the enemy doesnt stop shooting at you after you exit its view 
func _on_enemy_vision_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		$Timer.wait_time = fire_rate
		angle_to_player = global_position.angle_to_point(plyer.global_position)
		$Timer.timeout.connect(_on_timer_timeout)
		$Timer.start()
	else:
		$Timer.stop()
func _on_timer_timeout() -> void:
	shoot()
	
