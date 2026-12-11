extends TextureButton

@export_enum("Upgrade 1", "Upgrade 2", "Upgrade 3", "Upgrade 4") var Type: String = "Upgrade 1"
@export var NextLevelNode: TextureButton = null
@export var toolTip: Node = null
@export var firstLevel: bool = false

func _ready() -> void:
	if firstLevel:
		visible = true
	else:
		visible = false
	
	toolTip.visible = false


func _on_mouse_entered() -> void:
	await get_tree().physics_frame
	if visible == true:
		toolTip.visible = true
		print("Mouse entered")

func _on_mouse_exited() -> void:
	if visible == true:
		toolTip.visible = false
		print("Mouse unentered")

func _on_pressed() -> void:
	
	if firstLevel:
		print('first level true')
		firstLevel = false
		visible = false
	
	
	if is_instance_valid(NextLevelNode):
		#mouse_filter = Control.MOUSE_FILTER_IGNORE
		#await get_tree().physics_frame
		NextLevelNode.visible = true
		visible = false
		print("clicked")
		
	else:
		print('culo')
		modulate.a = .5
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		
		
	
	match Type:
		"Upgrade 1":
			print("Upgrade 1")
			
		"Upgrade 2":
			print("Upgrade 2")
		
		"Upgrade 3":
			print("Upgrade 3")
	
