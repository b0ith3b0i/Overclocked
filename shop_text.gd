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
