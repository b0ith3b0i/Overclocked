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
@onready var player_sight_cast: RayCast2D = $playerSightCast

@export var enemy_speed = 1.5
@export var enemy_can_shoot: bool = true
@export var enemy_bullet = preload("res://Scenes/Enemy/enemy_bullet_test.tscn")
@export var nearby_player = [Node2D]
@export var player_in_sight: bool = false
@export var enemy_1_max_hp = 25

var rayCastSeePlayer: bool = false

var Player: Node = null

func _physics_process(delta: float) -> void:
	# Add the gravity
	if gravity:
		if not is_on_floor():
			velocity += get_gravity() * delta
			

	
	if is_instance_valid(Player):
		# Moves it slowly towards player
		if rayCastSeePlayer == true:
			global_position += global_position.direction_to(Player.global_position) * enemy_speed
		
		
		if global_position.distance_to(Player.global_position) < 300:
			player_sight_cast.target_position = to_local(Player.global_position)
		
			if player_sight_cast.is_colliding():
				rayCastSeePlayer = true if player_sight_cast.get_collider().is_in_group("player") else false
		else:
			rayCastSeePlayer = false
	# Try to retrive what entities are inside of the area
	#nearby_player.get_overlapping_bodies()
	#_on_enemy_vision_body_entered.call(Node2D)
	

func _ready() -> void:
	$Timer.timeout.connect(_on_timer_timeout)
	Player = get_tree().get_first_node_in_group("player")

func take_damage(amount: int) -> void:
	health -= amount


	
func shoot():
	if not enemy_can_shoot:
		return
	enemy_can_shoot = false
	
	# Creates a clone of the bullet to shoot
	var eb = enemy_bullet.instantiate()
	get_tree().root.call_deferred("add_child", eb)
	eb.global_transform  = global_transform 
	# Tried to add bullet speed and it just didnt work ill fix it later
	#b.global_transform = bullet_speed_mult
	eb.rotation = global_position.angle_to_point(plyer.global_position)
	
	# Adds a cooldown to shooting, the lower fire_rate is, the faster you can shoot, this is not a multiplier
	await get_tree().create_timer(fire_rate).timeout
	enemy_can_shoot = true

## This currently works, but the enemy doesnt stop shooting at you after you exit its view 
## I need to make an array to get this to work but i dont have time rn
func _on_enemy_vision_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		$Timer.wait_time = fire_rate
		angle_to_player = global_position.angle_to_point(plyer.global_position)
		$Timer.start()
		player_in_sight = true
		
func _on_enemy_vision_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		$Timer.stop()
		player_in_sight = false
		
func _on_timer_timeout() -> void:
	if player_in_sight:
		shoot()
		
		if not player_in_sight:
			$Timer.stop()
			player_in_sight = false
			return
	
