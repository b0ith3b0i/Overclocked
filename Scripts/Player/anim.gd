extends Node

var dir = Input.get_axis("left", "right")
var offset: float = deg_to_rad(90)

func anim(delta: float):
	# ANIMATION HANDLER
	
	if dir != 0: # Flip sprite
		owner.sprite.flip_h = dir == -1
		
	if owner.is_on_floor(): # Sprite rotation
		var normal: Vector2 = owner.get_floor_normal()
		owner.sprite.rotation = normal.angle() + offset
	else: # Smoothly reset rotation in the air
		owner.sprite.rotation = lerp_angle(owner.sprite.rotation, 0.0, 10 * delta)

	if owner.is_on_floor():
			if Input.is_action_pressed("right") or Input.is_action_pressed("left"):
				if !owner.crouching:
					if owner.velocity.x > 700 or owner.velocity.x < -700 :
						owner.sprite.play(str(owner.pchar)+"sprint") # Sprint anim
					else:
						owner.sprite.play(str(owner.pchar)+"walk") # Walk anim
				if owner.crouching or owner.poo.is_colliding():
					owner.sprite.play(str(owner.pchar)+"slide") # Slide anim
			else:
				owner.sprite.play(str(owner.pchar)+"idle") # Idle anim
				owner.STATS[owner.pchar]["spd"] = owner.STATS[owner.pchar]["spd_base"]
				if owner.crouching or owner.poo.is_colliding():
					owner.sprite.play(str(owner.pchar)+"crouch") # Crouch anim
	else: # In the air
		if !owner.wallrun:
			if owner.is_on_wall() and !owner.is_on_floor() and owner.velocity.y > 0 and owner.velocity.x != 0:
				if Input.is_action_just_pressed("jump"):
					owner.sprite.play(str(owner.pchar)+"walljump") # Walljump anim
			else:
				if Input.is_action_just_pressed("down"):
					owner.sprite.play(str(owner.pchar)+"stomp") # Stomp anim
	
	if owner.is_on_floor() and Input.is_action_just_pressed("jump"):
		owner.sprite.play(str(owner.pchar)+"jump") # Jump anim
		await owner.sprite.animation_finished
	if !owner.is_on_floor() and !owner.jumping:
		owner.sprite.play(str(owner.pchar)+"fall") # Fall anim
		if owner.diving:
			owner.sprite.play(str(owner.pchar)+"dive") # Dive anim

		#if wallrun:
			#if Input.is_action_pressed("right") or Input.is_action_pressed("left"):
				#$Sprite.play(str(pchar)+"runwall") # Wallrun anim
			#else:
				#$Sprite.play(str(pchar)+"climbup") # Climbing up anim
		#if climbing:
			#if Input.is_action_pressed("up"):
				#$Sprite.play(str(pchar)+"climbup") # Climbing up anim
			#elif Input.is_action_pressed("down"):
				#$Sprite.play(str(pchar)+"climbdown") # Climbing down anim
			#else:
				#$Sprite.play(str(pchar)+"climbidle") # Still on the ladder anim
		#if is_wall_sliding and pchar == 3:
			#$Sprite.play(str(pchar)+"wall") # Felix-exclusive wall stick anim

	# air squash
	if not owner.is_on_floor():
		owner.hit_the_ground = false
		if owner.sprite.scale.y > 0.5 and owner.sprite.scale.x > 0.5:
			owner.sprite.scale.y = remap(abs(owner.velocity.y*0.7), 0, abs(owner.STATS[owner.pchar]["jmp"]), 0.75, 1.75)
			owner.sprite.scale.x = remap(abs(owner.velocity.y*0.7), 0, abs(owner.STATS[owner.pchar]["jmp"]), 1.25, 0.75)
	
	# floor squash
	if not owner.hit_the_ground and owner.is_on_floor():
		owner.hit_the_ground = true
		owner.sprite.scale.x = remap(abs(owner.velocity.y), 0, abs(1700), 1.2, 2.0)
		owner.sprite.scale.y = remap(abs(owner.velocity.y), 0, abs(1700), 0.8, 0.5)
	
	# bash squash
	if Input.is_action_just_pressed("action") and !owner.diving:
		owner.sprite.scale.x = remap(abs(owner.velocity.y*2), 0, abs(1700), 1.2, 2.0)
		owner.sprite.scale.y = remap(abs(owner.velocity.y), 0, abs(1700), 0.8, 0.5)
	

	# resets to default
	owner.sprite.scale.x = lerp(owner.sprite.scale.x, 1.0, 1.0 - pow(0.01, delta))
	owner.sprite.scale.y = lerp(owner.sprite.scale.y, 1.0, 1.0 - pow(0.01, delta))
