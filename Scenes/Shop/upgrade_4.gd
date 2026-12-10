extends RichTextLabel
@export var upgrade_3_label = 'upgrade_4'
var win98_font: Font = preload("res://Fonts/ms-w98-ui-main/OTF/MSW98UI-Bold.otf")
### This would change when youre in each section, such as OFF or DEF
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	push_font_size(15)
	push_font(win98_font)
	append_text(upgrade_3_label)
