class_name enemy
extends CharacterBody2D

@export var gravity: bool = false
@export var health = 50
@export var damage = 1
@export var fire_rate = 0.5
var angle 
var angle_to_player
@export var player = "res://Scenes/Player/player.tscn"
@export var enemy_can_shoot: bool = true
@export var enemy_bullet = preload("res://Scenes/Enemy/enemy_bullet_test.tscn")
func _physics_process(delta: float) -> void:
	# Add the gravity
	if gravity:
		if not is_on_floor():
			velocity += get_gravity() * delta

func take_damage(amount: int) -> void:
	health -= amount


# Called when the node enters the scene tree for the first time.
func on_body_entered(body):
	print('body entered')
	if body.name == ('player'):
		print('player entered')
		angle_to_player = global_position.angle_to_point(player)
		shoot()
	
	
func shoot():
	print('shoot')
	if not enemy_can_shoot:
		return
	enemy_can_shoot = false
	
	# Creates a clone of the bullet to shoot
	var eb = enemy_bullet.instantiate()
	get_tree().current_scene.add_child(eb)
	eb.global_transform  = global_transform 
	# Tried to add bullet speed and it just didnt work ill fix it later
	#b.global_transform = bullet_speed_mult
	eb.rotation = global_position.angle_to_point(player)
	
	# Adds a cooldown to shooting, the lower fire_rate is, the faster you can shoot, this is not a multiplier
	await get_tree().create_timer(fire_rate).timeout
	enemy_can_shoot = true
	
	
