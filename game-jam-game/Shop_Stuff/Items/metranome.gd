extends Button

var Player: Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Player = get_tree().get_first_node_in_group("PlayerGroup")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	if Player.health > 25:
		Player.WaveSpeed = Player.WaveSpeed - .5
		get_tree().paused = false
		Player.health = Player.health - 25
		Player.CheckHealth()
		queue_free()
	pass # Replace with function body.


func _on_continue_pressed() -> void:
	get_tree().paused = false
	Player.health = Player.health + 10
	Player.CheckHealth()
	queue_free()
	pass # Replace with function body.
