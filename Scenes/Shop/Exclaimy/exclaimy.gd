extends Area2D

@onready var interactable: Area2D = $interactable
@onready var sprite_2d: Sprite2D = $Sprite2D
const Shop = preload("res://Scenes/Shop/shop.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	interactable.interact = _on_interact
	
	
func _on_interact():
	# Open the shop UI
	var popup_instance = Shop.instantiate()
	$CanvasLayer.add_child(popup_instance)
	Globals.minimap_visible = false
	interactable.is_interactable = false
	popup_instance.tree_exited.connect(_on_shop_closed)
	pass

func _on_shop_closed():
	interactable.is_interactable = true
	Globals.minimap_visible = true
