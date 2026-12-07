extends Area2D


# Called when the node enters the scene tree for the first time.
func on_body_entered(body):
	print('body entered')
	if body.name == ('player'):
		print('player entered')
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
