extends Button
var Player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Player = get_tree().get_first_node_in_group("PlayerGroup")
	pass # Replace with function sbody.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	if Player.health > 30:
		Player.WavePeirce = Player.WavePeirce + 1
		get_tree().paused = false
		Player.health = Player.health - 30
		Player.CheckHealth()
		queue_free()
	pass # Replace with function body.


func _on_continue_pressed() -> void:
	get_tree().paused = false
	Player.health = Player.health + 20
	Player.CheckHealth()
	queue_free()
	pass # Replace with function body.
