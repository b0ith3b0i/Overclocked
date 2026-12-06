extends Node


func jump():
	
	if owner.is_on_floor():
		if owner.coyote:
			owner.coyote = false
			owner.coyotetimer.stop()
	else:
		if !owner.coyote:
			owner.coyotetimer.start()
			owner.coyote = true

	# Handle jump
	var normal = owner.get_floor_normal()
	if Input.is_action_just_pressed("jump") and (owner.is_on_floor() or !owner.coyotetimer.is_stopped()):
		if !owner.poo.is_colliding():
			owner.jbtimer.start()
			
	if owner.is_on_floor() and !owner.jbtimer.is_stopped():
		if owner.crouching == true:
			owner.bhopping = true
			owner.velocity.y = owner.STATS[owner.pchar]["jmp"] /2
		else:
			owner.velocity.y = owner.STATS[owner.pchar]["jmp"]
		owner.velocity.x += normal.x * owner.slope_jump
		owner.jumping = true
		#owner.crouching = false
		owner.coyotetimer.stop()
		owner.coyote = true

	# Jump cutting
	if (Input.is_action_just_released("jump") or owner.is_on_ceiling()) and owner.jumping:
		owner.velocity.y *= 0.5
		owner.jumping = false

	#if Input.is_action_just_released("jump") and owner.bhopping:
			#owner.bhopping = false

	# Coyote Time
	#if !owner.is_on_floor() and owner.last_floor and !owner.jumping:
		#owner.coyote = true
		#$CoyoteTimer.start()
