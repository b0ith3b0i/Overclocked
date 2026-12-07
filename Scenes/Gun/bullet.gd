extends Area2D
@export var fire_rate = 10
@export var damage = 1
@export var count = 1
@export var speed = 750

pass
func _physics_process(delta):
	position += transform.x * speed * delta

func _on_Bullet_body_entered(body):
	if body.is_in_group("enemy"):
		body.queue_free()
	queue_free()


### NEVER let me code again i dont know WHAt im doing
