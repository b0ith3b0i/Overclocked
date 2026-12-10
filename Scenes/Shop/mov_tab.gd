extends TextureButton

func _on_pressed() -> void:
	Globals.shop_tab = 'MOV'
	print(Globals.shop_tab)
