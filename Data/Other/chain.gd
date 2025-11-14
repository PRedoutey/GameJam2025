extends Line2D


var player1: CharacterBody2D
var player2: CharacterBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player1 = get_node("../Player1")
	player2 = get_node("../Player2")
	
	
	points = [Vector2.ZERO, Vector2.ZERO]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if is_instance_valid(player1) and is_instance_valid(player2):
		#to_local converts to local positions for the line
		points[0] = to_local(player1.global_position)
		points[1] = to_local(player2.global_position)
	
	#print(points)
