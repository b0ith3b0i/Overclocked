extends Node

var canboost = false
var drift_dur = 0.0

# Called when the node enters the scene tree for the first time.
func bash(_delta: float):
	var _dir = Input.get_axis("left", "right")
	if Input.is_action_just_pressed("action"):
		if owner.pchar == 1: # FARON
			if owner.is_on_floor() and owner.canbash: # BASH
				owner.canbash = false
				owner.bashtimer.start()
				if !(owner.velocity.x > 1000) or !(owner.velocity.x < -1000):
					if owner.sprite.flip_h == false:
						owner.velocity.x += owner.STATS[owner.pchar]["bash"] 
					if owner.sprite.flip_h == true:
						owner.velocity.x -= owner.STATS[owner.pchar]["bash"]
			if !owner.is_on_floor() and !owner.diving: # DIVE
				owner.velocity.y += 200
				owner.diving = true
				if !(owner.velocity.x > 1000) or !(owner.velocity.x < -1000):
					if owner.sprite.flip_h == false:
						owner.velocity.x += owner.STATS[owner.pchar]["bash"] 
					if owner.sprite.flip_h == true:
						owner.velocity.x -= owner.STATS[owner.pchar]["bash"]


# Drift
	#if Input.is_action_pressed("bash") and owner.is_on_floor():
		#owner.dit.start()
		##owner.bt.start()
		#owner.drifting = true
		#owner.current_fric = owner.STATS[owner.pchar]["fric_drift"] if owner.drifting and owner.is_on_floor() else owner.STATS[owner.pchar]["fric"] 
		#owner.velocity.x = move_toward(owner.velocity.x, 0, owner.STATS[owner.pchar]["spd"] * delta)
	#if Input.is_action_just_released("bash") and owner.is_on_floor() and owner.drifting:
			#owner.drifting = false
			#print("drift released")
			#if owner.sprite.flip_h == false:
				#owner.velocity.x += owner.STATS[owner.pchar]["bash"]*3
			#if owner.sprite.flip_h == true:
				#owner.velocity.x -= owner.STATS[owner.pchar]["bash"]*3


func _on_drift_init_timer_timeout() -> void:
	pass



func _on_bash_timer_timeout() -> void:
	owner.canbash = true
