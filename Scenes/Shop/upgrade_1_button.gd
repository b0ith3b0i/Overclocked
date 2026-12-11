extends TextureButton

@export var tooltip: Node = null

func _on_pressed() -> void:
	if Globals.credits >= 150:
		print('buy item')
		Globals.credits -= 150
	else:
		print('yo broke ash')

func _process(_delta: float) -> void:
	if get_global_mouse_position().distance_to(self.global_position + (size/2)) < 50:
		tooltip.visible = true
	else:
		tooltip.visible = false


#func _on_mouse_entered() -> void:
	#print("hds")
	#
#
#func _on_mouse_exited() -> void:
	#
