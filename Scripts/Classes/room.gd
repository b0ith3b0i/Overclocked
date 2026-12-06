class_name room
extends Node

@export var init_spawn: Marker2D
@onready var player = get_tree().get_first_node_in_group("player")

func _ready() -> void:
	# Spawns player wherever the INIT SPAWN is
	player.global_position = init_spawn.global_position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
