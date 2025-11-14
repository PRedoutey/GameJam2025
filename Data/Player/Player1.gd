extends CharacterBody2D



#hi pat, welcome to my mess ^.^

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const MAX_JUMPS = 2
var cur_jumps = MAX_JUMPS


#Chain Stuff
var ForceMultiplier = 1.75
@onready var other_player = get_node("../Player2")
var DistanceTo:float # Distance to other Player
var DirectionTo:Vector2 #Direction to other Player

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		cur_jumps = 2		

	# Handle jump.
	if Input.is_action_just_pressed("P1_Jump"):
		if cur_jumps != 0:
			velocity.y = JUMP_VELOCITY
			cur_jumps -= 1
	
	
	#Quits the game!
	if Input.is_action_just_pressed("ui_cancel"):
		get_tree().quit()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	

	#if other_player:
		#var new_position := position + velocity * delta
		#if new_position.distance_to(other_player.position) > Globals.MAX_DISTANCE:
			#var dir = other_player.position.direction_to(position) 
			#velocity -= dir * velocity.dot(dir)
			#
			#
			##Jump Check, can't jump if your higher
			#if (position.y < other_player.position.y):
				#if is_on_floor():
					#velocity.y = 0
				#else: 
					#velocity += get_gravity() * delta
		#checkDistance()

			
	move_and_slide()
