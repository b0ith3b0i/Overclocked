extends Node


func walk():
	# Get the input direction and handle the movement/deceleration.
	var dir = Input.get_axis("left", "right")
	if !owner.is_on_ceiling():# and owner.sliding == false:
		if dir != 0:
			owner.velocity.x = lerp(owner.velocity.x, dir * owner.STATS[owner.pchar]["spd"], owner.STATS[owner.pchar]["accel"])
		else:
			owner.velocity.x = lerp(owner.velocity.x, 0.0, owner.STATS[owner.pchar]["fric"])
	
	if dir != 0:# and owner.is_on_floor(): # Flip sprite
		owner.sprite.flip_h = dir == -1
