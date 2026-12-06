extends Node


func _ready() -> void:
	# Puts the player into the test room when the game starts
	change_ep(null,"res://Scenes/rooms/map.tscn",0)


func _process(_delta: float) -> void:
	pass
	# Pause / Options menu
	#if Input.is_action_just_pressed("start"):
		#if get_tree().paused == false:
			#var instance = opts.instantiate()
			#add_child(instance)
			#get_tree().paused = true


func change_ep(old_room: room, new_room_path: String, _spawn_id: int):
	if old_room:
		old_room.free()
		
	var new_room: room = load(new_room_path).instantiate()
	#new_ep = add_to_group("Episode")
	#new_ep.beaten
	
	add_child(new_room)
	move_child(new_room, -2)
