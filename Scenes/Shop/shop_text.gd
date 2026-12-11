extends RichTextLabel
@export var shop_label = 'Shop Placeholder'
var win98_font: Font = preload("res://Fonts/ms-w98-ui-main/OTF/MSW98UI-Bold.otf")
### This would change when youre in each section, such as OFF or DEF
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	push_font_size(40)
	push_font(win98_font)
	append_text(shop_label)
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Globals.shop_tab == "OFF":
		clear()
		shop_label = 'Shop OFF'
		append_text(shop_label)
	elif Globals.shop_tab == "DEF":
		clear()
		shop_label = 'Shop DEF'
		append_text(shop_label)
	elif Globals.shop_tab == "ECN":
		clear()
		shop_label = 'Shop ECN'
		append_text(shop_label)
	elif Globals.shop_tab == "VIR":
		clear()
		shop_label = 'Shop VIR'
		append_text(shop_label)
	elif Globals.shop_tab == "MOV":
		clear()
		shop_label = 'Shop MOV'
		append_text(shop_label)
	else:
		shop_label = 'Shop uhhh something has fucked up'
		append_text(shop_label)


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
