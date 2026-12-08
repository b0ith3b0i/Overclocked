extends Area2D
@onready var gun: Area2D = $"."
var angle 
var max_distance = 0.1
var mouse_position
@onready var plyer = get_tree().get_first_node_in_group("player")
@onready var object = get_tree().get_first_node_in_group("player")


# Called when the node enters the scene tree for the first time.
func _process(_delta: float) -> void:
	mouse_position = get_global_mouse_position()
	var distance = global_position.distance_to(mouse_position) 
	distance = clamp(distance, 0, max_distance)
	angle = global_position.angle_to_point(mouse_position)
	# the line below somehow made the gun fly towards the mouse so i deemed it unessescary
	#gun.global_position = Vector2(global_position.x + distance * cos(angle), global_position.y + distance * sin(angle))
	gun.rotation = angle
	
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.

# this didnt work but im commenting just in case
#func _process(delta: float) -> void:
	#var mouse_pos = get_global_mouse_position()
	#var player_pos = player.global_transform.origin
	#var distance = player_pos.distance_to(mouse_pos)
	#var mouse_dir = (mouse_pos-player_pos).normalized()
	#if distance > radius:
		#mouse_pos = player_pos + (mouse_dir * radius)
	#object.global_transform.origin = mouse_pos
