extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	# close the UI
	pass # Replace with function body.


func _on_off_tab_pressed() -> void:
	Globals.shop_tab = 'OFF'
	print(Globals.shop_tab)


func _on_def_tab_pressed() -> void:
	Globals.shop_tab = 'DEF'
	print(Globals.shop_tab)


func _on_ecn_tab_pressed() -> void:
	Globals.shop_tab = 'ECN'
	print(Globals.shop_tab)
	
func _on_vir_tab_pressed() -> void:
	Globals.shop_tab = 'VIR'
	print(Globals.shop_tab)


func _on_mov_tab_pressed() -> void:
	Globals.shop_tab = 'MOV'
	print(Globals.shop_tab)
