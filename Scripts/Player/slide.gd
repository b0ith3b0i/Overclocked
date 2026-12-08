extends Node

const SLOPE_THRESHOLD_ANGLE = deg_to_rad(15)
var dir = Input.get_axis("left", "right")

func slide(_delta: float):
	if Input.is_action_pressed("down"):
		# Slide
		if owner.is_on_floor():#and owner.canbash == false:
			owner.crouching = true
			owner.sliding = true
			var floor_angle = owner.get_floor_angle()
			if !owner.poo.is_colliding() and (abs(floor_angle) == 0.0):
				pass
				#owner.velocity.x = move_toward(owner.velocity.x, 0, owner.STATS[owner.pchar]["spd"] * delta)
			# Sliding on slopes increases speed cap
			if abs(floor_angle) != 0.0: #and (owner.velocity.x > 0):
				pass
		else:
			owner.crouching = false
			owner.sliding = false
	else:
		owner.crouching = false
		owner.sliding = false

	# Stomp
	if Input.is_action_pressed("down"):
		if !owner.is_on_floor() and !owner.jumping:# and !owner.bhopping:
			if owner.bhopping:
				owner.velocity.y += owner.STATS[owner.pchar]["stomp"]/10
			else:
				owner.velocity.y += owner.STATS[owner.pchar]["stomp"]
			owner.crouching = false
			owner.stomping = true
			#owner.diving = false
	if owner.is_on_floor() and owner.stomping:
		owner.stomping = false
		var floor_angle = owner.get_floor_angle()
		if abs(floor_angle) != 0.0 and !(owner.velocity.x > 1500 or owner.velocity.x < -1500):
			owner.velocity.x += (owner.y_velo_store * dir)

	# Goes back to base speed
	if owner.is_on_floor() and (owner.velocity.x < 1000 or owner.velocity.x > -1000):
		owner.STATS[owner.pchar]["spd"] = owner.STATS[owner.pchar]["spd_base"]
