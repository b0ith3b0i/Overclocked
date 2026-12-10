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
#func _process(delta: float) -> void:
	#pass


func _on_ecn_tab_pressed() -> void:
	pass # Replace with function body.


func _on_vir_tab_pressed() -> void:
	pass # Replace with function body.


func _on_mov_tab_pressed() -> void:
	pass # Replace with function body.


func _on_def_tab_pressed() -> void:
	pass # Replace with function body.


func _on_off_tab_pressed() -> void:
	pass # Replace with function body.


func _on_pressed() -> void:
	pass # Replace with function body.
