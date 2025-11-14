extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const MAX_JUMPS = 2
var cur_jumps = MAX_JUMPS

#Chain Stuff
var ForceMultiplier = 1.75
@onready var other_player = get_node("../Player1")
var DistanceTo:float # Distance to other Player
var DirectionTo:Vector2 #Direction to other Player

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		cur_jumps = 2		

		

	# Handle jump.
	if Input.is_action_just_pressed("P2_Jump"):
		if cur_jumps != 0:
			velocity.y = JUMP_VELOCITY
			cur_jumps -= 1

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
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
					
	move_and_slide()
	
