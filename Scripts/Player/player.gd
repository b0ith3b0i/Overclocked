class_name player
extends CharacterBody2D

## VARIABLE DECLARATION

var STATS = {
	1: {
		"spd": 700,
		"jmp": -750,
		"fric": 0.2,
		"accel": 0.1,
		"stomp": 800,
		"bash": 1000,
		"walljump_vel": Vector2(3000, -1000),
		"spd_base": 700
	},

}

# owner.STATS[owner.pchar]["spd"]  (FOR REFERENCE)


@export var grav = 2500
var grav_ = 2500
@export var wall_grav = 300
@export var slope_jump = 700
@export var max_fall = 1000
@export var Bullet = preload("res://Scenes/Gun/bullet.tscn")

var current_fric
var drifting = false
var pchar = 1
var controllable = true
var jumping = false
var wall_sliding = false
var hit_the_ground = false
var wallrun = false
var crouching = false
var stomping = false
var diving = false
var y_velo_store = 0.0
var bhopping = false
var sliding = false
var coyote = false  # Track whether we're in coyote time or not
var last_floor = false  # Last frame's on-floor state


var fire_rate = 0.5 # How many times you can shoot per second, this is a flat number that becomes the timer, not a multiplier
var can_shoot: bool = true # Makes the time between shots work
@export var bullet_speed_mult = 1.5 # How fast the bullet travels, the part i tried to use this for doesnt work yet


@onready var wall1 = $wall1
@onready var wall2 = $wall2
@onready var sprite = $Sprite
@onready var coll = $Coll
@onready var poo = $poo
@onready var jbtimer = $JumpBufferTimer
@onready var coyotetimer = $CoyoteTimer


## MAIN SCRIPT

func _ready() -> void:
	controllable = true
	Globals.Player = self

func _physics_process(delta: float) -> void:
# Add the gravity.
	if not is_on_floor():
		if velocity.y < 1000: # Maximum fall limit. Loops back to 1000 if it hits the limit.
			velocity.y += 2500 * delta
		else:
			velocity.y = 1000
	else:
		jumping = false
		stomping = false
		diving = false
		bhopping = false
		

	if Input.is_action_pressed("down") and !$poo.is_colliding() and is_on_floor() and !is_on_wall():
		# Crouching so he can smell the piss and shit on the floor
		crouching = true
		coll.disabled = true
	else:
		if !$poo.is_colliding():
			#$CrouchTimer.start()
			crouching = false
			coll.disabled = false
	

	$Comps/walk.walk()
	$Comps/jump.jump()
	$Comps/slide.slide(delta)
	$Comps/wall.wall(delta)
	#$Comps/anim.anim(delta)
	#$Comps/bash.bash(delta)
	
	move_and_slide()
	last_floor = is_on_floor()
	y_velo_store = velocity.y
	
	#if (velocity.x > 500 or velocity.x < -500):# and is_on_floor():
		#$RunPart.emitting = true
	#else:
		#$RunPart.emitting = false
	

	#Shooting
	if Input.is_action_pressed("shoot"):
		shoot()
	
func _on_coyote_timer_timeout():
	coyote = false
	
## pew pew

	# The shots dont follow the player very closely,
	# Moving fast makes them feel like they desync rn
func shoot():
	if not can_shoot:
		return
	can_shoot = false
	
	# Creates a clone of the bullet to shoot
	var b = Bullet.instantiate()
	get_tree().current_scene.add_child(b)
	b.global_transform  = global_transform 
	# Tried to add bullet speed and it just didnt work ill fix it later
	#b.global_transform = bullet_speed_mult
	b.rotation = global_position.angle_to_point(get_global_mouse_position())
	
	# Adds a cooldown to shooting, the lower fire_rate is, the faster you can shoot, this is not a multiplier
	await get_tree().create_timer(fire_rate).timeout
	can_shoot = true
