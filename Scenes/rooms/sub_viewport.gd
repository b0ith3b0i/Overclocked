extends SubViewport
#@onready var world_2d: TileMapLayer = $floor
@onready var plaer: CharacterBody2D = $"../../../Player"
@onready var camera_2d: Camera2D = $Camera2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var map_instance = preload("res://Scenes/rooms/map.tscn").instantiate()
	map_instance.name = 'map'
	get_tree().root.add_child.call_deferred(map_instance)
	world_2d = get_tree().root.world_2d


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	$Camera2D.position = plaer.position 
