extends TextureButton

func _on_pressed() -> void:
	Globals.shop_tab = 'ECN'
	print(Globals.shop_tab)
