extends TextureButton

func _on_pressed() -> void:
	Globals.shop_tab = 'DEF'
	print(Globals.shop_tab)
