extends Node


func wall(_delta: float):
	
	if (owner.is_on_wall() or owner.wall1.is_colliding() or owner.wall2.is_colliding()) and !owner.stomping:
		owner.wall_sliding = true
	# Not on a wall anymore
	else:
		owner.wall_sliding = false
		
	if owner.wall_sliding:
		# Lowers your gravity while on the wall
		owner.velocity.y = min(owner.velocity.y, owner.wall_grav)

		# Wall Jump
		if Input.is_action_just_pressed("jump") and !owner.is_on_floor():
			owner.velocity = owner.STATS[owner.pchar]["walljump_vel"]
			# Flip direction based on wall normal if needed
			if owner.get_wall_normal().x > 0:
				owner.velocity.x = owner.STATS[owner.pchar]["walljump_vel"].x
			else:
				owner.velocity.x = -owner.STATS[owner.pchar]["walljump_vel"].x
