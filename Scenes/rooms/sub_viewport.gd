extends SubViewport
#@onready var world_2d: TileMapLayer = $floor
@onready var player: CharacterBody2D = $"../../../Player"
@onready var camera_2d: Camera2D = $Camera2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#world_2d = get_tree().root.Game.map
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	$Camera2D.position = player.position 
