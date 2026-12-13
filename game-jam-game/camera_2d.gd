extends Camera2D

@export var player: Node2D
var target_pos: Vector2

func _ready():
	target_pos = player.global_position

func _process(delta):
	if player:
		target_pos = player.global_position
		# Interpolate towards the target position
		global_position = global_position.lerp(target_pos, 60.0 * delta)
